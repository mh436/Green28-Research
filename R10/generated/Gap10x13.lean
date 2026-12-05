import Rup10x13
import GapWords

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28 Green28R06

namespace Green28R10.Gap10x13

abbrev words : List Profile := Rup10x13.words

def witnesses : List (ℕ × ℕ) :=
  []

theorem checked_hits : allHits [11] words witnesses = true := rfl

theorem solves : GapSolves 10 13 [11] := by
  intro A B c da db zero
  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) Rup10x13.covered

end Green28R10.Gap10x13

