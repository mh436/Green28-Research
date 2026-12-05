import Case03x07K16Base2

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x07K16

theorem h1533 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p59 G) → (p119 G) → (¬p121 G) → (p184 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1535 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p185 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1536 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p59 G) → (p121 G) → (p185 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1537 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (¬p179 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1539 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p123 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1540 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p180 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1541 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p60 G) → (p123 G) → (¬p125 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1542 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p125 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1543 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p181 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1545 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p127 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1546 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p182 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1547 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p60 G) → (p127 G) → (¬p129 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1548 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p129 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1549 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p183 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1551 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p131 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1552 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p184 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1554 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p133 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1555 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p185 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1556 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p60 G) → (p133 G) → (¬p135 G) → (p185 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1557 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p60 G) → (p135 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1558 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (¬p179 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1559 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (¬p180 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1561 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (p137 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1564 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (p139 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1565 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (p182 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1567 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (p141 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1570 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (p143 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1572 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p61 G) → (p143 G) → (¬p145 G) → (p184 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1573 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (p145 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1576 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (p147 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1577 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p61 G) → (p149 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1578 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (¬p179 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1580 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1582 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (p151 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1585 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (p153 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1588 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (p155 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1591 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (p157 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1594 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1595 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (p161 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1596 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p62 G) → (p163 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1600 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p63 G) → (¬p182 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1605 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p63 G) → (p166 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1608 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p63 G) → (p167 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1611 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p63 G) → (p168 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1612 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p63 G) → (p169 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1614 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p63 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1616 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p123 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1617 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p186 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1618 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p64 G) → (p123 G) → (¬p125 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1619 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p125 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1620 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p187 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1621 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p64 G) → (p125 G) → (¬p127 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1622 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p127 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1623 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p188 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1624 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p64 G) → (p127 G) → (¬p129 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1625 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p129 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1626 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p189 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1627 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p64 G) → (p129 G) → (¬p131 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1628 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p131 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1629 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p190 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1630 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p64 G) → (p131 G) → (¬p133 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1631 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p133 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1632 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p191 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1633 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p64 G) → (p133 G) → (¬p135 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1634 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p135 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1635 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p64 G) → (p192 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1636 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p64 G) → (p135 G) → (p192 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1637 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1639 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p137 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1640 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p187 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1641 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p65 G) → (p137 G) → (¬p139 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1642 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p139 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1644 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p65 G) → (p139 G) → (¬p141 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1645 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p141 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1646 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p189 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1647 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p65 G) → (p141 G) → (¬p143 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1648 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p143 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1649 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p190 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1650 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p65 G) → (p143 G) → (¬p145 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1651 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p145 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1652 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p191 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1653 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p65 G) → (p145 G) → (¬p147 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1654 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p147 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1655 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p192 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1656 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p65 G) → (p147 G) → (¬p149 G) → (p192 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1657 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p65 G) → (p149 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1659 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p66 G) → (¬p187 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1661 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p66 G) → (p151 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1664 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p66 G) → (p153 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1667 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p66 G) → (p155 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1669 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p66 G) → (p155 G) → (¬p157 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1670 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p66 G) → (p157 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1673 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p66 G) → (p159 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1676 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p66 G) → (p161 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1677 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p66 G) → (p163 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1680 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p67 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1682 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p67 G) → (p165 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1685 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p67 G) → (p166 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1688 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p67 G) → (p167 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1691 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p67 G) → (p168 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1694 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p67 G) → (p169 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1695 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p67 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1696 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p67 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1699 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p193 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1700 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p68 G) → (p137 G) → (¬p139 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1701 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p139 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1702 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p194 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1703 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p68 G) → (p139 G) → (¬p141 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1704 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p141 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1705 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p195 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1706 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p68 G) → (p141 G) → (¬p143 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1707 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p143 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1708 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p196 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1709 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p68 G) → (p143 G) → (¬p145 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1710 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p145 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1711 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p197 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1712 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p68 G) → (p145 G) → (¬p147 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1713 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p147 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1714 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p198 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1715 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p68 G) → (p147 G) → (¬p149 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1716 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p149 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1717 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p68 G) → (p199 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1718 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p68 G) → (p149 G) → (p199 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1719 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (¬p193 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1721 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p151 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1722 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p194 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1724 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p153 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1725 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p195 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1727 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p155 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1728 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p196 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1730 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p157 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1731 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p197 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1733 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p159 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1734 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p198 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1736 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p161 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1737 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p199 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1738 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p69 G) → (p161 G) → (¬p163 G) → (p199 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1739 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p69 G) → (p163 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1741 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h1743 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (p165 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1745 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p70 G) → (p165 G) → (¬p166 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1746 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (p166 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1749 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (p167 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1752 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (p168 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1755 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (p169 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1756 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (p199 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1758 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1759 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p70 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1764 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p153 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1765 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p201 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1767 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p155 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1768 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p202 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1770 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p157 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p203 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1773 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p159 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1774 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p204 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1776 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p161 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1777 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p205 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1778 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p71 G) → (p161 G) → (¬p163 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1780 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p71 G) → (p206 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1781 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p71 G) → (p163 G) → (p206 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1784 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p165 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1785 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p201 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1787 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p166 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1788 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p202 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1790 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p167 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1791 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p203 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1793 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p168 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1794 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p204 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1796 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p169 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1797 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p205 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1799 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p170 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h1800 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p206 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1801 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p72 G) → (p170 G) → (¬p171 G) → (p206 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1802 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p72 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1808 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p73 G) → (p208 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1811 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p73 G) → (p209 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1814 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p73 G) → (p210 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p73 G) → (p211 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1820 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p73 G) → (p212 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1823 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p73 G) → (p213 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h1824 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p73 G) → (p171 G) → (p213 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1825 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h1826 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h1827 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h1828 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h1829 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 4 = G.x 2 + G.y 1)) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  omega

theorem h1830 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h1831 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h1832 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h1834 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬ (G.x 0 + G.y 6 = G.x 1 + G.y 4)) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h1835 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h1836 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h1837 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

end Green28R16.Case03x07K16

