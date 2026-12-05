import Case05x05K16Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x05K16

theorem h1494 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (p270 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1495 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p48 G) → (p271 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1501 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p49 G) → (p165 G) → (¬p167 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1513 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p49 G) → (p173 G) → (p269 G) → (¬p270 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=4) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h1535 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p51 G) → (¬p132 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1536 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p132 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h1537 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p181 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h1538 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p51 G) → (p132 G) → (¬p134 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1539 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p134 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1540 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p182 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1541 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p51 G) → (p134 G) → (¬p136 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1542 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p136 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1543 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p183 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1544 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p51 G) → (p136 G) → (¬p138 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1545 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p138 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1546 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p184 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1548 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p140 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1549 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p185 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1551 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p142 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1552 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p186 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1554 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p51 G) → (p144 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1557 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1558 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p52 G) → (¬p146 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1559 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p146 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1560 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p182 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1562 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p148 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1563 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p183 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1564 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p52 G) → (p148 G) → (¬p150 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1565 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p150 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1566 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p184 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1568 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p152 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1569 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p185 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1571 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p154 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1572 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p186 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1574 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p52 G) → (p156 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1578 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (¬p181 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1579 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (¬p182 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1581 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p160 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1582 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p183 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1584 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p162 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1585 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p184 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1586 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p53 G) → (p162 G) → (¬p164 G) → (p184 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1587 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p164 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1588 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p185 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1590 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p166 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1591 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p186 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1593 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p168 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1596 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p53 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1599 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (¬p182 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1600 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (¬p183 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1602 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (p174 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1605 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (p175 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1608 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (p176 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1611 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (p177 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1614 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (p178 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1615 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (p179 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1616 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p54 G) → (p180 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1617 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p55 G) → (¬p146 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1618 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p146 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1619 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p188 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1620 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p55 G) → (p146 G) → (¬p148 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1621 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p148 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1622 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p189 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1623 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p55 G) → (p148 G) → (¬p150 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1624 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p150 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1625 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p190 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1626 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p55 G) → (p150 G) → (¬p152 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1627 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p152 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1628 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p191 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1629 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p55 G) → (p152 G) → (¬p154 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1630 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p154 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1631 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p192 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1632 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p55 G) → (p154 G) → (¬p156 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1633 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p156 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1634 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p193 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1635 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p55 G) → (p156 G) → (¬p158 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1636 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p158 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1637 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p55 G) → (p194 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1639 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1640 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p56 G) → (¬p160 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1641 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p160 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1642 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p189 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1643 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p56 G) → (p160 G) → (¬p162 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1644 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p162 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1645 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p190 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1646 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p56 G) → (p162 G) → (¬p164 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1647 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p164 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1648 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p191 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1649 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p56 G) → (p164 G) → (¬p166 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1650 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p166 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1651 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p192 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1652 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p56 G) → (p166 G) → (¬p168 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1653 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p168 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1654 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p193 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1655 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p56 G) → (p168 G) → (¬p170 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1656 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p170 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1658 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p56 G) → (p170 G) → (¬p172 G) → (p194 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1659 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p56 G) → (p172 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1660 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (¬p188 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1661 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (¬p189 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1663 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p174 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1666 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p175 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1667 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p191 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1669 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p176 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1670 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p192 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1671 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p57 G) → (p176 G) → (¬p177 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1672 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p177 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1673 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p193 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1675 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p178 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1678 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p179 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1679 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p57 G) → (p180 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1680 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p58 G) → (¬p160 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h1681 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p160 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1682 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p195 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1683 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p58 G) → (p160 G) → (¬p162 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1684 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p162 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1685 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p196 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1686 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p58 G) → (p162 G) → (¬p164 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1687 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p164 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1688 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p197 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1689 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p58 G) → (p164 G) → (¬p166 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1690 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p166 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1691 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p198 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1692 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p58 G) → (p166 G) → (¬p168 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1693 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p168 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1694 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p199 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1695 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p58 G) → (p168 G) → (¬p170 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1696 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p170 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1697 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p200 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1698 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p58 G) → (p170 G) → (¬p172 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1699 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p172 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1700 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p58 G) → (p201 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1701 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p58 G) → (p172 G) → (p201 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1702 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1704 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p174 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1706 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p59 G) → (p174 G) → (¬p175 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1707 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p175 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1708 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p197 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1709 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p59 G) → (p175 G) → (¬p176 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1710 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p176 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1711 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p198 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1712 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p59 G) → (p176 G) → (¬p177 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1713 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p177 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1714 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p199 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1715 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p59 G) → (p177 G) → (¬p178 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1716 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p178 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1717 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p200 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1718 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p59 G) → (p178 G) → (¬p179 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1719 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p179 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1720 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p201 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1721 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p59 G) → (p179 G) → (¬p180 G) → (p201 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1722 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p59 G) → (p180 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1726 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p60 G) → (p174 G) → (¬p175 G) → (p202 G) → (¬p203 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1727 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p175 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1728 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p203 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1729 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p60 G) → (p175 G) → (¬p176 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1730 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p176 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1731 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p204 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1732 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p60 G) → (p176 G) → (¬p177 G) → (p204 G) → (¬p205 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1733 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p177 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1734 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p205 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1735 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p60 G) → (p177 G) → (¬p178 G) → (p205 G) → (¬p206 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1736 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p178 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1737 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p206 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1738 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p60 G) → (p178 G) → (¬p179 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1739 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p179 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1740 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p207 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1741 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p60 G) → (p179 G) → (¬p180 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1742 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p180 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1743 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p60 G) → (p208 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1744 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p60 G) → (p180 G) → (p208 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1745 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (¬p132 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1746 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p61 G) → (p132 G) → (¬p134 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h1747 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p134 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1748 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p216 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1749 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p61 G) → (p134 G) → (¬p136 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1750 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p136 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1751 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p217 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1752 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p61 G) → (p136 G) → (¬p138 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1753 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p138 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1754 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p218 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1755 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p61 G) → (p138 G) → (¬p140 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1756 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p140 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1757 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p219 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1758 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p61 G) → (p140 G) → (¬p142 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1759 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p142 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1760 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p220 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1763 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p61 G) → (p221 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1766 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p62 G) → (¬p146 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h1767 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p146 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1768 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p216 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1769 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p62 G) → (p146 G) → (¬p148 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1770 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p148 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1771 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p217 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1772 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p62 G) → (p148 G) → (¬p150 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1773 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p150 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1774 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p218 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1775 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p62 G) → (p150 G) → (¬p152 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1776 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p152 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1777 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p219 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1778 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p62 G) → (p152 G) → (¬p154 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1779 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p154 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1780 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p220 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1781 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p62 G) → (p154 G) → (¬p156 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1782 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p156 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1783 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p62 G) → (p221 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1788 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1789 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p63 G) → (¬p160 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1790 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p160 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1791 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p217 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1792 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p63 G) → (p160 G) → (¬p162 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1793 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p162 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1794 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p218 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1795 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p63 G) → (p162 G) → (¬p164 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1796 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p164 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1797 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p219 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1798 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p63 G) → (p164 G) → (¬p166 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1799 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p166 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1800 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p220 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1801 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p63 G) → (p166 G) → (¬p168 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1802 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p168 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1803 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p221 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1804 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p63 G) → (p168 G) → (¬p170 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1805 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p170 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1808 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p63 G) → (p172 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1809 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1810 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (¬p217 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1812 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p174 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1814 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p64 G) → (p174 G) → (¬p175 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1815 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p175 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1816 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p219 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1817 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p64 G) → (p175 G) → (¬p176 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1818 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p176 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1819 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p220 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1820 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p64 G) → (p176 G) → (¬p177 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1821 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p177 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1822 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p221 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1823 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (¬p64 G) → (p177 G) → (¬p178 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1824 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p178 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1827 {s : Nat} (G : Grid 5 5 s) (cap : s≤16) :
    (p64 G) → (p179 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

end Green28R16.Case05x05K16

