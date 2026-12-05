import Rup08x20
import GapWords

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28 Green28R06

namespace Green28R10.Gap08x20

abbrev words : List Profile := Rup08x20.words

def witnesses : List (ℕ × ℕ) :=
  [(6,7),(3,10),(0,13),(0,13)]

theorem checked_hits : allHits [13,14] words witnesses = true := rfl

theorem solves : GapSolves 8 20 [13,14] := by
  intro A B c da db zero
  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) Rup08x20.covered

end Green28R10.Gap08x20

