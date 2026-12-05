import Gap07x21

open Green28R10 Green28R10.Gap07x21

-- Two alternatives supplied for the same actual word in the pilot.
example : gapHit [13,14] (words.headD ([],[])) (4,10) = true := rfl
example : gapHit [13,14] (words.headD ([],[])) (6,8) = true := rfl

-- The reviewer supplied (0,13). Replacing it by (1,13) still hits degree 14,
-- but the short factor has a zero in position 1 of word zero.
example : allHits [13,14] words ((1,13) :: witnesses.tail) = false := rfl
