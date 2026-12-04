import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x06

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [2],
   [6],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [8],
   [20],
   [-21,1],
   [-21,-2],
   [21,-1,2],
   [-22,3],
   [-22,-4],
   [22,-3,4],
   [-23,5],
   [-23,-6],
   [23,-5,6],
   [21,22,23]]

private def chunk1 : List (List Int) :=
  [[-24,1],
   [-24,7],
   [24,-1,-7],
   [-24,2],
   [-24,8],
   [-25,1],
   [-25,9],
   [25,-1,-9],
   [-26,3],
   [-26,7],
   [26,-3,-7],
   [-25,2,26],
   [-25,10,26],
   [-2,-10,-26],
   [-26,4,25],
   [-26,8,25],
   [-4,-8,-25],
   [-27,1],
   [-27,11],
   [27,-1,-11],
   [-28,3],
   [-28,9],
   [28,-3,-9],
   [-29,5]]

private def chunk2 : List (List Int) :=
  [[-29,7],
   [29,-5,-7],
   [-27,2,28,29],
   [-27,12,28,29],
   [-2,-12,-28],
   [-2,-12,-29],
   [-28,4,27,29],
   [-28,10,27,29],
   [-4,-10,-27],
   [-4,-10,-29],
   [-29,6,27,28],
   [-29,8,27,28],
   [-6,-8,-27],
   [-6,-8,-28],
   [-30,1],
   [-30,13],
   [30,-1,-13],
   [-31,3],
   [-31,11],
   [31,-3,-11],
   [-32,5],
   [-32,9],
   [32,-5,-9],
   [-30,2,31,32]]

private def chunk3 : List (List Int) :=
  [[-30,14,31,32],
   [-2,-14,-31],
   [-2,-14,-32],
   [-31,4,30,32],
   [-31,12,30,32],
   [-4,-12,-30],
   [-4,-12,-32],
   [-32,6,30,31],
   [-32,10,30,31],
   [-6,-10,-30],
   [-6,-10,-31],
   [-33,1],
   [-33,15],
   [33,-1,-15],
   [-34,3],
   [-34,13],
   [34,-3,-13],
   [-35,5],
   [-35,11],
   [35,-5,-11],
   [-33,2,34,35],
   [-33,16,34,35],
   [-2,-16,-34],
   [-2,-16,-35]]

private def chunk4 : List (List Int) :=
  [[-34,4,33,35],
   [-34,14,33,35],
   [-4,-14,-33],
   [-4,-14,-35],
   [-35,6,33,34],
   [-35,12,33,34],
   [-6,-12,-33],
   [-6,-12,-34],
   [-36,1],
   [-36,17],
   [36,-1,-17],
   [-37,3],
   [-37,15],
   [37,-3,-15],
   [-38,5],
   [-38,13],
   [38,-5,-13],
   [-36,2,37,38],
   [-36,18,37,38],
   [-2,-18,-37],
   [-2,-18,-38],
   [-37,4,36,38],
   [-37,16,36,38],
   [-4,-16,-36]]

private def chunk5 : List (List Int) :=
  [[-4,-16,-38],
   [-38,6,36,37],
   [-38,14,36,37],
   [-6,-14,-36],
   [-6,-14,-37],
   [-39,1],
   [-39,19],
   [39,-1,-19],
   [-40,3],
   [-40,17],
   [40,-3,-17],
   [-41,5],
   [-41,15],
   [41,-5,-15],
   [-39,2,40,41],
   [-39,20,40,41],
   [-2,-20,-40],
   [-2,-20,-41],
   [-40,4,39,41],
   [-40,18,39,41],
   [-4,-18,-39],
   [-4,-18,-41],
   [-41,6,39,40],
   [-41,16,39,40]]

private def chunk6 : List (List Int) :=
  [[-6,-16,-39],
   [-6,-16,-40],
   [-42,3],
   [-42,19],
   [42,-3,-19],
   [-43,5],
   [-43,17],
   [43,-5,-17],
   [-42,4,43],
   [-42,20,43],
   [-4,-20,-43],
   [-43,6,42],
   [-43,18,42],
   [-6,-18,-42],
   [-44,5],
   [-44,19],
   [44,-5,-19],
   [-44,6],
   [-44,20]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := hm 0 13 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,-2] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,3] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-4] := hm 0 18 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,-6] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,22,23] := hm 0 23 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,-1,-7] := hm 1 2 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,9] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,-1,-9] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-3,-7] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-26] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,4,25] := hm 1 14 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-1,-11] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-3,-9] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-5,-7] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-28] := hm 2 4 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-27] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-28] := hm 2 13 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h6 hm _s0 v0

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h12 hm _s0 v0

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h16 hm v0 _s0

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h22 hm v0 _s0

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h168 hm arg
  have _s1 : ¬p 22 := fun arg => h169 hm arg
  exact h24 hm _s0 v0 _s1

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 21 := Classical.byContradiction (fun arg => h170 hm arg)
  exact h18 hm _s0 v0

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 21 := Classical.byContradiction (fun arg => h170 hm arg)
  exact h19 hm _s0 v0

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h164 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h166 hm arg)
  exact h27 hm v0 _s0 _s1

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h164 hm arg)
  exact h32 hm v0 _s0 v1

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h171 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h166 hm arg)
  exact h35 hm v0 _s0 _s1

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h175 hm arg)
  exact h38 hm _s0 v0 _s1

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 25 := Classical.byContradiction (fun arg => h175 hm arg)
  have _s1 : ¬p 3 := fun arg => h172 hm arg
  exact h39 hm _s0 _s1 v0

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h177 hm arg)
  exact h31 hm _s0 v0

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h164 hm arg)
  exact h44 hm v0 _s0 v1

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h171 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h178 hm arg)
  exact h47 hm v0 _s0 _s1

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h165 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h166 hm arg)
  exact h50 hm v0 _s0 _s1

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h180 hm arg)
  exact h53 hm _s0 v0 _s1

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h61 hm _s0 _s1 v0

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h183 hm arg
  exact h179 hm _s0 v0

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h13 hm arg)
  have _s2 : p 27 := Classical.byContradiction (fun arg => h180 hm arg)
  exact h62 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h185 hm)

theorem decoded : (numeric data).relabel (decode 2 6) = specification 2 6 [] := by rfl

theorem covered : (specification 2 6 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 6) unsat

#print axioms covered

end Green28R06.Pair02x06

