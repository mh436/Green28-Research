import Words07x15
import Pair07x15
import Normalize

open Green28R06
namespace Green28R07

theorem pilot_seven_fifteen : Solves 7 15 := by
  intro A B c da db
  exact normalized_fair_pair c da db profiles07x15 (excludes07x15 c da db) Pair07x15.covered

end Green28R07
