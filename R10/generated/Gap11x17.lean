import Rup11x17
import GapWords

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28 Green28R06

namespace Green28R10.Gap11x17

abbrev words : List Profile := Rup11x17.words

def witnesses : List (ℕ × ℕ) :=
  [(0,14),(11,2),(11,2),(11,2),(11,2),(5,8),(0,13),(0,13),(0,13),(8,5),(5,8),(0,13),(0,13),(0,13),(0,13),(0,13)]

theorem checked_hits : allHits [13,14] words witnesses = true := rfl

theorem solves : GapSolves 11 17 [13,14] := by
  intro A B c da db zero
  exact normalized_fair_pair c da db words (reject_hits c zero checked_hits) Rup11x17.covered

end Green28R10.Gap11x17

