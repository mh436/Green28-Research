import Total22
import Total23

open Green28R02 Green28R06
namespace Green28R07

theorem sizes_through_23 (m n : Nat) (pos : 0<m) (le : m≤n) (cap : m+n≤23) : Solves m n := by
  by_cases old : m+n≤21
  · exact Green28R06.all_sizes m n pos le old
  by_cases mid : m+n=22
  · exact total_22 m n pos le mid
  exact total_23 m n pos le (by omega)

theorem fair_through_twenty_three : FairThrough 23 := finite_of_pairs 23 sizes_through_23

end Green28R07
