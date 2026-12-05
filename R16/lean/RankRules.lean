import EqualityRules

namespace Green28R16
theorem equal_of_rank {r c s} (G : Grid r c s) {i j k l}
    (hi : i<r) (hj : j<c) (hk : k<r) (hl : l<c)
    (eq : G.rank (G.x i+G.y j)=G.rank (G.x k+G.y l)) : G.x i+G.y j=G.x k+G.y l := by
  rcases lt_trichotomy (G.x i+G.y j) (G.x k+G.y l) with h|h|h
  · exact ((G.strict hi hj hk hl h).ne eq).elim
  · exact h
  · exact ((G.strict hk hl hi hj h).ne eq.symm).elim
end Green28R16
