import RankRules

namespace Green28R16

theorem level_lo {r c s i j n} (G : Grid r c s) (hi : i<r) (hj : j<c) (h : n≤i+j) :
    n≤G.rank (G.x i+G.y j) := le_trans h (G.chain hi hj)

theorem level_hi {r c s K i j n} (G : Grid r c s) (cap : s≤K) (hi : i<r) (hj : j<c)
    (h : K+1+i+j<n+r+c) : ¬n≤G.rank (G.x i+G.y j) := by
  have := (G.rank_window hi hj).2
  omega

theorem equal_level {r c s} (G : Grid r c s) {a b n : Nat} (h : a=b) (lo : n≤G.rank a)
    (no : ¬n≤G.rank b) : False := no (h ▸ lo)

theorem equal_from_levels {r c s i j k l n} (G : Grid r c s) (hi : i<r) (hj : j<c)
    (hk : k<r) (hl : l<c) (ne : G.x i+G.y j≠G.x k+G.y l)
    (a : n≤G.rank (G.x i+G.y j)) (b : ¬n+1≤G.rank (G.x i+G.y j))
    (d : n≤G.rank (G.x k+G.y l)) (e : ¬n+1≤G.rank (G.x k+G.y l)) : False :=
  ne (equal_of_rank G hi hj hk hl (by omega))

theorem level_step {a b n : Nat} (h : a<b) (lo : n≤a) (no : ¬n+1≤b) : False := by omega

theorem level_nest {a n : Nat} (lo : n+1≤a) (no : ¬n≤a) : False := by omega

end Green28R16
