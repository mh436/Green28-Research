import Rup10x18
import GapWords

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28 Green28R06

namespace Green28R10.Gap10x18

abbrev words : List Profile := Rup10x18.words

def witnesses : List (ℕ × ℕ) :=
  [(0,13),(2,11)]

theorem checked_hits : allHits [13,14] words witnesses = true := rfl

theorem solves : GapSolves 10 18 [13,14] := by
  intro A B c da db zero
  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) Rup10x18.covered

end Green28R10.Gap10x18

