import Rup07x16
import GapWords

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28 Green28R06

namespace Green28R10.Gap07x16

abbrev words : List Profile := Rup07x16.words

def witnesses : List (ℕ × ℕ) :=
  [(0,11),(0,11),(3,8),(1,10),(1,10),(0,11)]

theorem checked_hits : allHits [11] words witnesses = true := rfl

theorem solves : GapSolves 7 16 [11] := by
  intro A B c da db zero
  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) Rup07x16.covered

end Green28R10.Gap07x16

