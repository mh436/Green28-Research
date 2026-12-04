import LeafCases
import Normalize
import Pair07x13

noncomputable section
open Green28

namespace Green28R06

theorem pilot_seven_thirteen : Solves 7 13 := by
  intro A B c da db
  exact normalized_fair_pair c da db profiles07x13 (excludes07x13 c da db) Pair07x13.covered

end Green28R06
