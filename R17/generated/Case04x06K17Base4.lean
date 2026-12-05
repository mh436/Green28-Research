import Case04x06K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K17

theorem h1620 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p168 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1621 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p258 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1622 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p48 G) → (p168 G) → (¬p170 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1623 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p170 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1624 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p259 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1625 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p48 G) → (p170 G) → (¬p172 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1627 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p48 G) → (p260 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1639 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p49 G) → (p178 G) → (¬p180 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1642 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p49 G) → (p180 G) → (¬p182 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1645 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p49 G) → (p182 G) → (¬p184 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1648 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p49 G) → (p184 G) → (¬p186 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1651 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p49 G) → (p186 G) → (¬p188 G) → (p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1653 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (¬p142 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1654 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (¬p144 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1657 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (p261 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1660 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (p262 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1663 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (p263 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1666 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (p264 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1669 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (p265 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1672 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (p266 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1674 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (p267 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1675 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p50 G) → (p268 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1676 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (¬p158 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1679 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p261 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1681 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p162 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1682 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p262 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p51 G) → (p162 G) → (¬p164 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1684 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p164 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1685 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p263 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1686 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p51 G) → (p164 G) → (¬p166 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1687 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p166 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1688 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p264 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1689 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p51 G) → (p166 G) → (¬p168 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1690 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p168 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1691 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p265 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1692 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p51 G) → (p168 G) → (¬p170 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1693 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p170 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1694 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p266 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1695 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p51 G) → (p170 G) → (¬p172 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1697 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p267 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1699 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p51 G) → (p268 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1703 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p52 G) → (p174 G) → (¬p176 G) → (p261 G) → (¬p262 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1718 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p52 G) → (p184 G) → (¬p186 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1721 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p52 G) → (p186 G) → (¬p188 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1724 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p52 G) → (p188 G) → (p268 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1726 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (¬p160 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1729 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (p269 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1732 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (p270 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1735 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (p271 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1738 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (p272 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1741 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (p273 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1744 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (p274 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1746 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (p275 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1747 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p53 G) → (p276 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1752 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p54 G) → (p176 G) → (¬p178 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1764 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p54 G) → (p184 G) → (¬p186 G) → (p273 G) → (¬p274 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p54 G) → (p188 G) → (p275 G) → (¬p276 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1795 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p56 G) → (¬p125 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1796 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p125 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1797 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p197 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1798 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p56 G) → (p125 G) → (¬p127 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1799 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p127 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1800 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p198 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1801 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p56 G) → (p127 G) → (¬p129 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1802 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p129 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1803 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p199 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1804 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p56 G) → (p129 G) → (¬p131 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1805 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p131 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1806 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p200 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1807 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p56 G) → (p131 G) → (¬p133 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1808 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p133 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1809 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p201 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1810 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p56 G) → (p133 G) → (¬p135 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1811 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p135 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1812 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p202 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1813 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p56 G) → (p135 G) → (¬p137 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1814 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p137 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1815 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p203 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p139 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1818 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p56 G) → (p204 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1820 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1821 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p57 G) → (¬p141 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1822 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p141 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1823 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p198 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1824 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p57 G) → (p141 G) → (¬p143 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1825 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p143 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1826 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p199 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1827 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p57 G) → (p143 G) → (¬p145 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1828 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p145 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1829 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p200 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1831 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p147 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1832 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p201 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1834 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p149 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1835 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p202 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1837 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p151 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1838 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p203 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1840 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p153 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1843 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p57 G) → (p155 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1844 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1845 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1847 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p157 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1848 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p199 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1850 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p159 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1851 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p200 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1853 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p161 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1854 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p201 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1856 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p163 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1857 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p202 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1859 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p165 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1860 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p203 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1862 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p167 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1865 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p58 G) → (p169 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1867 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (¬p197 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1868 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (¬p198 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1869 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1871 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (p173 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1874 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (p175 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1877 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (p177 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1880 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (p179 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1883 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (p181 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1886 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1887 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p59 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1891 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p60 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1892 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p60 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1894 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p60 G) → (p189 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1897 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p60 G) → (p190 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1900 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p60 G) → (p191 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1903 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p60 G) → (p192 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1906 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p60 G) → (p193 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1908 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p60 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=0) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1910 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p61 G) → (¬p141 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1911 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p141 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1912 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p205 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1913 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p61 G) → (p141 G) → (¬p143 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1914 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p143 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1915 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p206 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1916 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p61 G) → (p143 G) → (¬p145 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1917 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p145 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1918 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p207 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1919 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p61 G) → (p145 G) → (¬p147 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1920 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p147 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1921 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p208 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1922 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p61 G) → (p147 G) → (¬p149 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1923 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p149 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1924 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p209 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1925 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p61 G) → (p149 G) → (¬p151 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1926 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p151 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1927 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p210 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1928 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p61 G) → (p151 G) → (¬p153 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1929 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p153 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1930 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p211 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1931 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p61 G) → (p153 G) → (¬p155 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1933 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p61 G) → (p212 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1935 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1937 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p157 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1938 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p206 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1939 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p62 G) → (p157 G) → (¬p159 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1940 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p159 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1941 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p207 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1943 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p161 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1944 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p208 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1946 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p163 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1947 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p209 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1948 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p62 G) → (p163 G) → (¬p165 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1949 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p165 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1950 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p210 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1951 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p62 G) → (p165 G) → (¬p167 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p167 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1953 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p211 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1954 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p62 G) → (p167 G) → (¬p169 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1955 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p169 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1956 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p212 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1958 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p62 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1959 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (¬p205 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1960 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (¬p206 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1962 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p173 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1963 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p207 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1965 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p175 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1968 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p177 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1971 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p179 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1973 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p63 G) → (p179 G) → (¬p181 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1974 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p181 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1975 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p211 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1977 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p183 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1980 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1981 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p63 G) → (p187 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1984 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p64 G) → (¬p207 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1986 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p64 G) → (p189 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1989 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p64 G) → (p190 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1992 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p64 G) → (p191 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1995 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p64 G) → (p192 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1998 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p64 G) → (p193 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2000 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p64 G) → (p193 G) → (¬p194 G) → (p212 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2001 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p64 G) → (p194 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2002 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p64 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2005 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p157 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2006 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p213 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2007 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p65 G) → (p157 G) → (¬p159 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2008 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p159 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2009 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p214 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2010 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p65 G) → (p159 G) → (¬p161 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2011 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p161 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2012 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p215 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2013 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p65 G) → (p161 G) → (¬p163 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2014 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p163 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2015 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p216 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2016 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p65 G) → (p163 G) → (¬p165 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2017 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p165 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2018 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p217 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2019 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p65 G) → (p165 G) → (¬p167 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2020 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p167 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2021 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p218 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2022 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p65 G) → (p167 G) → (¬p169 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2023 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p169 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2024 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p219 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2025 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p65 G) → (p169 G) → (¬p171 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2026 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p171 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p65 G) → (p220 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2028 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p65 G) → (p171 G) → (p220 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2031 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p173 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2033 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p66 G) → (p173 G) → (¬p175 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2034 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p175 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2035 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p215 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2037 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p177 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2038 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p216 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2040 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p179 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2041 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p217 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2042 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p66 G) → (p179 G) → (¬p181 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2043 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p181 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2044 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p218 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2046 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p183 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2047 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p219 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2048 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p66 G) → (p183 G) → (¬p185 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2049 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p185 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2050 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p220 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2051 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p66 G) → (p185 G) → (¬p187 G) → (p220 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2052 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p66 G) → (p187 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2056 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p189 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2059 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p190 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2062 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p191 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

end Green28R16.Case04x06K17

