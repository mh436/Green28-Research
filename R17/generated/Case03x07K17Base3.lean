import Case03x07K17Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x07K17

theorem h1519 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (p222 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1522 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (p223 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1525 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (p224 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1527 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1552 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p51 G) → (p177 G) → (p225 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1580 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p53 G) → (p98 G) → (¬p100 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1601 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p53 G) → (p112 G) → (p193 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1603 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p54 G) → (¬p114 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1606 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p54 G) → (p114 G) → (¬p116 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1609 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p54 G) → (p116 G) → (¬p118 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1618 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p54 G) → (p122 G) → (¬p124 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1624 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p54 G) → (p126 G) → (¬p128 G) → (p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1628 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p55 G) → (¬p130 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1631 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p55 G) → (p130 G) → (¬p132 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1646 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p55 G) → (p140 G) → (¬p142 G) → (p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1713 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p114 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1714 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p194 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1716 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p116 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1717 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p195 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1718 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p59 G) → (p116 G) → (¬p118 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1719 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p118 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1720 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p196 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1722 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p120 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1723 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p197 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1725 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p122 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1726 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p198 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1728 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p124 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1729 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p199 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1730 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p59 G) → (p124 G) → (¬p126 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1732 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p200 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1733 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p59 G) → (p126 G) → (¬p128 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1735 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p59 G) → (p201 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1736 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p59 G) → (p128 G) → (p201 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1737 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1739 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p130 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1740 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p195 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1742 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p132 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1743 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p196 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1745 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p134 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1746 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p197 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1748 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p136 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1749 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p198 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1751 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p138 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1752 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p199 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1754 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p140 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1755 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p200 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1757 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p142 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1758 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p201 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1759 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p60 G) → (p142 G) → (¬p144 G) → (p201 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1760 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p60 G) → (p144 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1761 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1762 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1764 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p146 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1767 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p148 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1768 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p197 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1770 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p150 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p198 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1773 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p152 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1774 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p199 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1776 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p154 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1777 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p200 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1779 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p156 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1780 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p201 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1782 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p158 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1783 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p61 G) → (p160 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1785 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1786 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (¬p196 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1788 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (p162 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1791 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (p164 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1794 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (p166 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1797 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (p168 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1800 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (p170 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1803 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (p172 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1805 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p62 G) → (p176 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1817 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p63 G) → (p180 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1820 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p63 G) → (p181 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1823 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p63 G) → (p182 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1824 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p63 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1825 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p63 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1826 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p63 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=1) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1829 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p202 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1831 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p132 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1832 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p203 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1833 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p64 G) → (p132 G) → (¬p134 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1834 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p134 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1835 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p204 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1836 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p64 G) → (p134 G) → (¬p136 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1837 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p136 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1838 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p205 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1839 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p64 G) → (p136 G) → (¬p138 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1840 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p138 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1841 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p206 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1842 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p64 G) → (p138 G) → (¬p140 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1843 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p140 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1844 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p207 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1845 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p64 G) → (p140 G) → (¬p142 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1846 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p142 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1847 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p208 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1848 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p64 G) → (p142 G) → (¬p144 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1849 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p144 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1850 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p64 G) → (p209 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1851 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p64 G) → (p144 G) → (p209 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1852 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1854 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p146 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1856 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p65 G) → (p146 G) → (¬p148 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1857 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p148 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1858 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p204 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1859 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p65 G) → (p148 G) → (¬p150 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1860 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p150 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1861 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p205 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1862 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p65 G) → (p150 G) → (¬p152 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1863 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p152 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1864 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p206 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1865 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p65 G) → (p152 G) → (¬p154 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1866 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p154 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1867 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p207 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1868 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p65 G) → (p154 G) → (¬p156 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1869 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p156 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1870 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p208 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1871 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p65 G) → (p156 G) → (¬p158 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1872 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p158 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1873 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p209 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1874 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p65 G) → (p158 G) → (¬p160 G) → (p209 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1875 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p65 G) → (p160 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1876 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1877 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (¬p203 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1879 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p162 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1882 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p164 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1883 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p205 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1885 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p166 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1888 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p168 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1891 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p170 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1893 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p66 G) → (p170 G) → (¬p172 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1894 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p172 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1895 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p209 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1896 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p66 G) → (p172 G) → (¬p174 G) → (p209 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1897 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p174 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1898 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p66 G) → (p176 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1901 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p67 G) → (¬p204 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1906 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p67 G) → (p179 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1909 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p67 G) → (p180 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1912 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p67 G) → (p181 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1915 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p67 G) → (p182 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1918 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p67 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1919 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p67 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1920 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p67 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=2) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1925 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p148 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1926 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p211 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1927 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p68 G) → (p148 G) → (¬p150 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1928 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p150 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1929 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p212 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1930 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p68 G) → (p150 G) → (¬p152 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1931 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p152 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1932 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p213 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1933 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p68 G) → (p152 G) → (¬p154 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1934 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p154 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1935 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p214 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1936 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p68 G) → (p154 G) → (¬p156 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1937 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p156 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1938 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p215 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1939 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p68 G) → (p156 G) → (¬p158 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1940 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p158 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1941 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p216 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1942 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p68 G) → (p158 G) → (¬p160 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1943 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p160 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h1944 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p68 G) → (p217 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1945 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p68 G) → (p160 G) → (p217 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1948 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p162 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1949 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p211 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1951 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p164 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1952 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p212 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1954 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p166 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1955 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p213 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1956 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p69 G) → (p166 G) → (¬p168 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1957 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p168 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1958 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p214 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1959 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p69 G) → (p168 G) → (¬p170 G) → (p214 G) → (¬p215 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1960 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p170 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1961 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p215 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1963 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p172 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1964 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p216 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1966 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p174 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h1967 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p217 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1969 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p69 G) → (p176 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1976 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p70 G) → (p179 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1979 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p70 G) → (p180 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1982 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p70 G) → (p181 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1985 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p70 G) → (p182 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1988 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p70 G) → (p183 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h1991 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p70 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1992 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p70 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1994 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p162 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1995 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p218 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1997 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p164 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1998 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p219 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2000 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p166 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2001 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p220 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2003 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p168 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2004 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p221 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2006 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p170 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2007 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p222 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2009 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p172 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2010 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p223 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2012 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p174 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2013 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p224 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2014 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p71 G) → (p174 G) → (¬p176 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2015 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p176 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2016 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p71 G) → (p225 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2017 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p71 G) → (p176 G) → (p225 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2018 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (¬p218 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2020 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p178 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2023 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p179 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2024 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p220 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2026 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p180 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2027 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p221 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2029 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p181 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2030 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p222 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2032 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p182 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2033 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p223 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2035 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p183 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2036 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p224 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2038 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p184 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2039 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p225 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2040 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p72 G) → (p184 G) → (¬p185 G) → (p225 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2041 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p72 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2044 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p73 G) → (p226 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p73 G) → (p227 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p73 G) → (p228 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2053 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p73 G) → (p229 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2056 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p73 G) → (p230 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2059 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p73 G) → (p231 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2062 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p73 G) → (p232 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2065 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p73 G) → (p233 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h2066 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p73 G) → (p185 G) → (p233 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h2067 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2068 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2069 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2070 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2071 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h2073 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case03x07K17

