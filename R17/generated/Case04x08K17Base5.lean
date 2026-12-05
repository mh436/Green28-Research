import Case04x08K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x08K17

theorem h1697 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p59 G) → (p230 G) → (¬p232 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1699 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (p298 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1702 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (p299 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1704 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p59 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1705 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p60 G) → (¬p236 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1706 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p236 G) → (¬p295 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1707 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p295 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1708 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p60 G) → (p236 G) → (¬p238 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1709 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p238 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1710 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p296 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1711 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p60 G) → (p238 G) → (¬p240 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1712 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p240 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1713 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p297 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1714 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p60 G) → (p240 G) → (¬p242 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1715 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p242 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1716 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p298 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1717 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p60 G) → (p242 G) → (¬p244 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1718 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p244 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1719 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p299 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1722 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p60 G) → (p300 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1725 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p61 G) → (¬p248 G) → (p295 G) → (¬p296 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1726 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p248 G) → (¬p296 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1727 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p296 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1728 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p61 G) → (p248 G) → (¬p250 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1729 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p250 G) → (¬p297 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1730 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p297 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1731 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p61 G) → (p250 G) → (¬p252 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1732 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p252 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1733 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p298 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1734 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p61 G) → (p252 G) → (¬p254 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1735 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p254 G) → (¬p299 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1736 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p299 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1737 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p61 G) → (p254 G) → (¬p256 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1738 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p256 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1739 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p61 G) → (p300 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1744 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p62 G) → (¬p260 G) → (p296 G) → (¬p297 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1747 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p62 G) → (p260 G) → (¬p262 G) → (p297 G) → (¬p298 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1750 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p62 G) → (p262 G) → (¬p264 G) → (p298 G) → (¬p299 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1753 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p62 G) → (p264 G) → (¬p266 G) → (p299 G) → (¬p300 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1756 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p62 G) → (p266 G) → (¬p268 G) → (p300 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1759 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (¬p236 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1761 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p238 G) → (¬p301 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1762 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p301 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p63 G) → (p238 G) → (¬p240 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1764 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p240 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1765 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p302 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1766 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p63 G) → (p240 G) → (¬p242 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1767 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p242 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1768 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p303 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1769 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p63 G) → (p242 G) → (¬p244 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p244 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p304 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1772 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p63 G) → (p244 G) → (¬p246 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1774 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p305 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1776 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p63 G) → (p306 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1779 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p301 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1780 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p64 G) → (p248 G) → (¬p250 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1781 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p250 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1782 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p302 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1783 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p64 G) → (p250 G) → (¬p252 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1784 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p252 G) → (¬p303 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1785 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p303 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1786 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p64 G) → (p252 G) → (¬p254 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1787 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p254 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1788 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p304 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1789 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p64 G) → (p254 G) → (¬p256 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1790 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p256 G) → (¬p305 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1791 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p305 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1792 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p64 G) → (p256 G) → (¬p258 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1793 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p258 G) → (¬p306 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1794 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p64 G) → (p306 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1797 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p65 G) → (¬p260 G) → (p301 G) → (¬p302 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1800 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p65 G) → (p260 G) → (¬p262 G) → (p302 G) → (¬p303 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1803 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p65 G) → (p262 G) → (¬p264 G) → (p303 G) → (¬p304 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1806 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p65 G) → (p264 G) → (¬p266 G) → (p304 G) → (¬p305 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1809 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p65 G) → (p266 G) → (¬p268 G) → (p305 G) → (¬p306 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1812 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p65 G) → (p268 G) → (¬p270 G) → (p306 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1814 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0.symm (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1817 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p307 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1820 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p308 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1821 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p66 G) → (p252 G) → (¬p254 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1822 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p254 G) → (¬p309 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1823 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p309 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1824 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p66 G) → (p254 G) → (¬p256 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1825 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p256 G) → (¬p310 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1826 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p310 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1827 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p66 G) → (p256 G) → (¬p258 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1828 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p258 G) → (¬p311 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1829 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p311 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1831 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p66 G) → (p312 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1832 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p67 G) → (¬p260 G) → (¬p307 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=5) (n:=7) G (by decide) (by decide) (by decide)) v2

theorem h1838 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p67 G) → (p262 G) → (¬p264 G) → (p308 G) → (¬p309 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1841 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p67 G) → (p264 G) → (¬p266 G) → (p309 G) → (¬p310 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1844 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p67 G) → (p266 G) → (¬p268 G) → (p310 G) → (¬p311 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1847 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p67 G) → (p268 G) → (¬p270 G) → (p311 G) → (¬p312 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1850 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p67 G) → (p270 G) → (p312 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1861 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p68 G) → (p266 G) → (¬p268 G) → (p315 G) → (¬p316 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1864 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p68 G) → (p268 G) → (¬p270 G) → (p316 G) → (¬p317 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1867 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p68 G) → (p270 G) → (p317 G) → (¬p318 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=2) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1871 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p69 G) → (p187 G) → (¬p190 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1887 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p70 G) → (p200 G) → (¬p202 G) → (¬p325 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1890 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p70 G) → (p202 G) → (¬p204 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1904 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p71 G) → (¬p212 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1907 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p71 G) → (p212 G) → (¬p214 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1910 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p71 G) → (p214 G) → (¬p216 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1913 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p71 G) → (p216 G) → (¬p218 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1924 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p72 G) → (¬p224 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1927 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p72 G) → (p224 G) → (¬p226 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1930 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p72 G) → (p226 G) → (¬p228 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1933 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p72 G) → (p228 G) → (¬p230 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1936 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p72 G) → (p230 G) → (¬p232 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1943 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p73 G) → (¬p236 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1946 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p73 G) → (p236 G) → (¬p238 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1949 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p73 G) → (p238 G) → (¬p240 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1952 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p73 G) → (p240 G) → (¬p242 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1961 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p74 G) → (¬p248 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1964 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p74 G) → (p248 G) → (¬p250 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1967 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p74 G) → (p250 G) → (¬p252 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1970 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p74 G) → (p252 G) → (¬p254 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1978 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p75 G) → (¬p260 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1981 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p75 G) → (p260 G) → (¬p262 G) → (p329 G) → (¬p330 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1984 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p75 G) → (p262 G) → (¬p264 G) → (p330 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1989 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p76 G) → (¬p200 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1990 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p76 G) → (¬p202 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1993 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p76 G) → (p331 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1996 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p76 G) → (p332 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1999 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p76 G) → (p333 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2002 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p76 G) → (p334 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2004 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p76 G) → (p335 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2005 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p76 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2006 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2007 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p77 G) → (p212 G) → (¬p214 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2009 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (p331 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2010 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p77 G) → (p214 G) → (¬p216 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2011 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (p216 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2012 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (p332 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2013 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p77 G) → (p216 G) → (¬p218 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2014 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (p218 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2015 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (p333 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2016 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p77 G) → (p218 G) → (¬p220 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2018 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (p334 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2021 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (p335 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2023 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p77 G) → (p336 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2026 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p331 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2027 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p78 G) → (p224 G) → (¬p226 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2028 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p226 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2029 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p332 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2030 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p78 G) → (p226 G) → (¬p228 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2031 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p228 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2032 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p333 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2033 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p78 G) → (p228 G) → (¬p230 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2034 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p230 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2035 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p334 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2036 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p78 G) → (p230 G) → (¬p232 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2037 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p232 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2038 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p335 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2041 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p78 G) → (p336 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2044 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p79 G) → (¬p236 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2045 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p236 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2046 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p332 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2047 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p79 G) → (p236 G) → (¬p238 G) → (p332 G) → (¬p333 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2048 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p238 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2049 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p333 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2050 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p79 G) → (p238 G) → (¬p240 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2051 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p240 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2052 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p334 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2053 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p79 G) → (p240 G) → (¬p242 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2054 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p242 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2055 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p335 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2056 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p79 G) → (p242 G) → (¬p244 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2057 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p244 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2058 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p79 G) → (p336 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2062 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (¬p332 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2064 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p248 G) → (¬p333 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2065 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p333 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2066 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p80 G) → (p248 G) → (¬p250 G) → (p333 G) → (¬p334 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2067 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p250 G) → (¬p334 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2068 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p334 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2069 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p80 G) → (p250 G) → (¬p252 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2070 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p252 G) → (¬p335 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2071 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p335 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2072 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p80 G) → (p252 G) → (¬p254 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2073 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p254 G) → (¬p336 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2074 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p336 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2076 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p80 G) → (p256 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2084 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p81 G) → (p260 G) → (¬p262 G) → (p334 G) → (¬p335 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2087 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p81 G) → (p262 G) → (¬p264 G) → (p335 G) → (¬p336 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2090 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p81 G) → (p264 G) → (¬p266 G) → (p336 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2094 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p82 G) → (¬p212 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2095 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p82 G) → (¬p214 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2098 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p82 G) → (p337 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2099 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p82 G) → (p216 G) → (¬p218 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2101 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p82 G) → (p338 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2104 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p82 G) → (p339 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2107 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p82 G) → (p340 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2109 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p82 G) → (p341 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2110 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p82 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2111 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p83 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2114 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p83 G) → (p337 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2115 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p83 G) → (p226 G) → (¬p228 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2116 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p83 G) → (p228 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2117 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p83 G) → (p338 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2118 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p83 G) → (p228 G) → (¬p230 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2120 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p83 G) → (p339 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2121 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p83 G) → (p230 G) → (¬p232 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2123 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p83 G) → (p340 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2124 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p83 G) → (p232 G) → (¬p234 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2126 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p83 G) → (p341 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2128 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p83 G) → (p342 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2131 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p337 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2132 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p84 G) → (p236 G) → (¬p238 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2134 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p338 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2135 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p84 G) → (p238 G) → (¬p240 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2136 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p240 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2137 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p339 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2138 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p84 G) → (p240 G) → (¬p242 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2139 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p242 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2140 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p340 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2141 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p84 G) → (p242 G) → (¬p244 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2142 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p244 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2143 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p341 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2144 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p84 G) → (p244 G) → (¬p246 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2146 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p84 G) → (p342 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2149 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p85 G) → (¬p248 G) → (p337 G) → (¬p338 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2150 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p248 G) → (¬p338 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2151 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p338 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2152 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p85 G) → (p248 G) → (¬p250 G) → (p338 G) → (¬p339 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2153 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p250 G) → (¬p339 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2154 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p339 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2155 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p85 G) → (p250 G) → (¬p252 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2156 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p252 G) → (¬p340 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2157 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p340 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2158 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p85 G) → (p252 G) → (¬p254 G) → (p340 G) → (¬p341 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2159 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p254 G) → (¬p341 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2160 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p341 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2161 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p85 G) → (p254 G) → (¬p256 G) → (p341 G) → (¬p342 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2162 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p256 G) → (¬p342 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2163 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p342 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2165 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (p85 G) → (p258 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2171 {s : Nat} (G : Grid 4 8 s) (cap : s≤17) :
    (¬p86 G) → (p260 G) → (¬p262 G) → (p339 G) → (¬p340 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case04x08K17

