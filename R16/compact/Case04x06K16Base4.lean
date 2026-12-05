import Case04x06K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K16

theorem h1659 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p58 G) → (p160 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1661 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (¬p185 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1662 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1663 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (¬p187 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1665 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (p164 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1668 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (p166 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1671 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (p168 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1674 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (p170 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1677 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (p172 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1678 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p59 G) → (p174 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1681 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1682 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (¬p187 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1683 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1685 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (p178 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1688 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (p179 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1691 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (p180 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1694 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (p181 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1695 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (p182 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1696 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p60 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1698 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p61 G) → (¬p136 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1699 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p136 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1700 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p192 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1701 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p61 G) → (p136 G) → (¬p138 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1702 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p138 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1703 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p193 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1704 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p61 G) → (p138 G) → (¬p140 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1705 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p140 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1706 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p194 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1707 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p61 G) → (p140 G) → (¬p142 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1708 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p142 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1709 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p195 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1710 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p61 G) → (p142 G) → (¬p144 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1711 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p144 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1712 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p196 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1713 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p61 G) → (p144 G) → (¬p146 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1714 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p146 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1715 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p197 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1716 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p61 G) → (p146 G) → (¬p148 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1718 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p61 G) → (p198 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1720 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1721 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p62 G) → (¬p150 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1722 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p150 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1723 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p193 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1724 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p62 G) → (p150 G) → (¬p152 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1725 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p152 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1726 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p194 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1728 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p154 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1729 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p195 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1730 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p62 G) → (p154 G) → (¬p156 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1731 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p156 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1732 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p196 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1733 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p62 G) → (p156 G) → (¬p158 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1734 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p158 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1735 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p197 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1737 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p160 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1738 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p198 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1740 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p62 G) → (p162 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1741 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (¬p192 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1742 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1744 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p164 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1747 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p166 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1748 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p195 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1749 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p63 G) → (p166 G) → (¬p168 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1750 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p168 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1753 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p170 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1754 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p197 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1755 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p63 G) → (p170 G) → (¬p172 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1756 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p172 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1759 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p174 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1760 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p63 G) → (p176 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1763 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p64 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1765 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p64 G) → (p178 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1768 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p64 G) → (p179 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p64 G) → (p180 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1774 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p64 G) → (p181 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1777 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p64 G) → (p182 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1778 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p64 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1781 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p150 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1782 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p199 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1783 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p65 G) → (p150 G) → (¬p152 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1784 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p152 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1785 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p200 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1786 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p65 G) → (p152 G) → (¬p154 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1787 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p154 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1788 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p201 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1789 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p65 G) → (p154 G) → (¬p156 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1790 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p156 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1791 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p202 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1792 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p65 G) → (p156 G) → (¬p158 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1793 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p158 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1794 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p203 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1795 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p65 G) → (p158 G) → (¬p160 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1796 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p160 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1797 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p204 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1798 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p65 G) → (p160 G) → (¬p162 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1799 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p162 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1800 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p65 G) → (p205 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1802 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (¬p199 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1804 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p164 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1806 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p66 G) → (p164 G) → (¬p166 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1807 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p166 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1809 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p66 G) → (p166 G) → (¬p168 G) → (p201 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1810 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p168 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1811 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p202 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1812 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p66 G) → (p168 G) → (¬p170 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1813 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p170 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1814 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p203 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1816 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p172 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1817 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p204 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1818 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p66 G) → (p172 G) → (¬p174 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1819 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p174 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1820 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p205 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1821 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p66 G) → (p174 G) → (¬p176 G) → (p205 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1822 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p66 G) → (p176 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1824 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p67 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1826 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p67 G) → (p178 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1829 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p67 G) → (p179 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1831 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p67 G) → (p179 G) → (¬p180 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1832 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p67 G) → (p180 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1834 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p67 G) → (p180 G) → (¬p181 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1835 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p67 G) → (p181 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1837 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p67 G) → (p181 G) → (¬p182 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1838 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p67 G) → (p182 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1840 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p67 G) → (p182 G) → (¬p183 G) → (p205 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1841 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p67 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1842 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p67 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1846 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p68 G) → (p164 G) → (¬p166 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1847 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p166 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1848 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p207 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1849 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p68 G) → (p166 G) → (¬p168 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1850 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p168 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1851 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p208 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1852 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p68 G) → (p168 G) → (¬p170 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1853 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p170 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1854 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p209 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1855 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p68 G) → (p170 G) → (¬p172 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1856 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p172 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1857 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p210 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1858 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p68 G) → (p172 G) → (¬p174 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1859 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p174 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1860 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p211 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1861 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p68 G) → (p174 G) → (¬p176 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1862 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p176 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1863 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p68 G) → (p212 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1864 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p68 G) → (p176 G) → (p212 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1870 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p179 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1872 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p69 G) → (p179 G) → (¬p180 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1873 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p180 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1875 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p69 G) → (p180 G) → (¬p181 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1876 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p181 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1877 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p210 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1878 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p69 G) → (p181 G) → (¬p182 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1879 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p182 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1880 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p211 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1881 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p69 G) → (p182 G) → (¬p183 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1882 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p183 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1883 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p212 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1884 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p69 G) → (p183 G) → (¬p184 G) → (p212 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1885 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p69 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1887 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p178 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1890 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p179 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1892 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p70 G) → (p179 G) → (¬p180 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1893 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p180 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1894 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p215 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1895 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p70 G) → (p180 G) → (¬p181 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1896 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p181 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1897 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p216 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1898 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p70 G) → (p181 G) → (¬p182 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1899 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p182 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1900 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p217 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1901 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p70 G) → (p182 G) → (¬p183 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1902 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p183 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1903 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p218 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1904 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p70 G) → (p183 G) → (¬p184 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1905 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p184 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h1906 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p70 G) → (p219 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1907 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p70 G) → (p184 G) → (p219 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1909 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p71 G) → (p122 G) → (¬p124 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1912 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p71 G) → (p124 G) → (¬p126 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1915 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p71 G) → (p126 G) → (¬p128 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1929 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p72 G) → (¬p136 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1932 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p72 G) → (p136 G) → (¬p138 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1935 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p72 G) → (p138 G) → (¬p140 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1938 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p72 G) → (p140 G) → (¬p142 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1941 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p72 G) → (p142 G) → (¬p144 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1944 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p72 G) → (p144 G) → (¬p146 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1947 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p72 G) → (p146 G) → (¬p148 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p73 G) → (¬p150 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1955 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p73 G) → (p150 G) → (¬p152 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1958 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p73 G) → (p152 G) → (¬p154 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1961 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p73 G) → (p154 G) → (¬p156 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1964 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p73 G) → (p156 G) → (¬p158 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1967 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p73 G) → (p158 G) → (¬p160 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1970 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p73 G) → (p160 G) → (¬p162 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1977 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p74 G) → (p164 G) → (¬p166 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1980 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p74 G) → (p166 G) → (¬p168 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1983 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p74 G) → (p168 G) → (¬p170 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1986 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p74 G) → (p170 G) → (¬p172 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1989 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p74 G) → (p172 G) → (¬p174 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2007 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p75 G) → (p181 G) → (¬p182 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2011 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (¬p136 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2013 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p138 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2014 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p234 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2015 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p76 G) → (p138 G) → (¬p140 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2016 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p140 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2017 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p235 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2018 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p76 G) → (p140 G) → (¬p142 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2019 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p142 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2020 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p236 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2021 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p76 G) → (p142 G) → (¬p144 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2022 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p144 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2023 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p237 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2024 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p76 G) → (p144 G) → (¬p146 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2025 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p146 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2026 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p238 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2027 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p76 G) → (p146 G) → (¬p148 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2028 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p148 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2029 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p239 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2031 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p76 G) → (p240 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2033 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p150 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2034 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p234 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2035 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p77 G) → (p150 G) → (¬p152 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2036 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p152 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2037 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p235 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2038 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p77 G) → (p152 G) → (¬p154 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2039 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p154 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2040 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p236 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2041 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p77 G) → (p154 G) → (¬p156 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2042 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p156 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2043 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p237 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2044 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p77 G) → (p156 G) → (¬p158 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2045 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p158 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2046 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p238 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p77 G) → (p158 G) → (¬p160 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2048 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p160 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2049 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p239 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p77 G) → (p160 G) → (¬p162 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p162 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2052 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p77 G) → (p240 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2053 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p77 G) → (p162 G) → (p240 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

end Green28R16.Case04x06K16

