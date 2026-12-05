import Rup06x22
import GapWords

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28 Green28R06

namespace Green28R10.Gap06x22

abbrev words : List Profile := Rup06x22.words

def witnesses : List (ℕ × ℕ) :=
  []

theorem checked_hits : allHits [13,14] words witnesses = true := rfl

theorem solves : GapSolves 6 22 [13,14] := by
  intro A B c da db zero
  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) Rup06x22.covered

end Green28R10.Gap06x22

