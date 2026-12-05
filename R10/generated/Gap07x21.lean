import Rup07x21
import GapWords

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28 Green28R06

namespace Green28R10.Gap07x21

abbrev words : List Profile := Rup07x21.words

def witnesses : List (ℕ × ℕ) :=
  [(0,13),(0,13),(4,10),(0,13),(0,13),(0,13),(3,10),(0,13),(0,13),(0,13),(5,8),(0,13),(0,13),(3,10),(0,13),(0,13),(0,13),(3,11),(0,13),(0,13),(0,13),(0,13),(0,13),(0,13),(0,13),(3,10),(0,13),(0,13),(0,13),(0,13),(3,10),(0,13),(0,13),(0,13),(3,10),(0,13),(0,13),(0,13),(5,8),(0,13),(0,13),(0,13),(3,10),(0,13),(2,11),(0,13),(0,13),(2,11),(0,13),(0,13),(2,11),(0,13),(4,9),(0,13),(2,11),(0,13),(0,13),(0,13),(0,13),(0,13),(0,13),(1,12),(0,13),(0,13),(1,12),(0,13),(0,13),(0,13),(0,13),(0,13),(1,12),(1,12),(0,13),(0,13),(0,13),(0,13),(2,11),(0,13),(0,13),(0,13),(1,12),(0,13),(0,13),(0,13),(1,12),(1,12),(0,13),(0,13)]

theorem checked_hits : allHits [13,14] words witnesses = true := rfl

theorem solves : GapSolves 7 21 [13,14] := by
  intro A B c da db zero
  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) Rup07x21.covered

end Green28R10.Gap07x21

