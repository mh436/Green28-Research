import Rup09x19
import GapWords

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28 Green28R06

namespace Green28R10.Gap09x19

abbrev words : List Profile := Rup09x19.words

def witnesses : List (ℕ × ℕ) :=
  [(0,14),(9,4),(0,13),(6,7),(0,13),(0,13),(1,12),(0,13)]

theorem checked_hits : allHits [13,14] words witnesses = true := rfl

theorem solves : GapSolves 9 19 [13,14] := by
  intro A B c da db zero
  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) Rup09x19.covered

end Green28R10.Gap09x19

