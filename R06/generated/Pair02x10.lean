import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x10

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
   [-22,21],
   [-24,23],
   [-26,25],
   [-28,27],
   [8],
   [28],
   [-29,1],
   [-29,-2],
   [29,-1,2],
   [-30,3],
   [-30,-4],
   [30,-3,4]]

private def chunk1 : List (List Int) :=
  [[-31,5],
   [-31,-6],
   [31,-5,6],
   [29,30,31],
   [-32,1],
   [-32,7],
   [32,-1,-7],
   [-32,2],
   [-32,8],
   [-33,1],
   [-33,9],
   [33,-1,-9],
   [-34,3],
   [-34,7],
   [34,-3,-7],
   [-33,2,34],
   [-33,10,34],
   [-2,-10,-34],
   [-34,4,33],
   [-34,8,33],
   [-4,-8,-33],
   [-35,1],
   [-35,11],
   [35,-1,-11]]

private def chunk2 : List (List Int) :=
  [[-36,3],
   [-36,9],
   [36,-3,-9],
   [-37,5],
   [-37,7],
   [37,-5,-7],
   [-35,2,36,37],
   [-35,12,36,37],
   [-2,-12,-36],
   [-2,-12,-37],
   [-36,4,35,37],
   [-36,10,35,37],
   [-4,-10,-35],
   [-4,-10,-37],
   [-37,6,35,36],
   [-37,8,35,36],
   [-6,-8,-35],
   [-6,-8,-36],
   [-38,1],
   [-38,13],
   [38,-1,-13],
   [-39,3],
   [-39,11],
   [39,-3,-11]]

private def chunk3 : List (List Int) :=
  [[-40,5],
   [-40,9],
   [40,-5,-9],
   [-38,2,39,40],
   [-38,14,39,40],
   [-2,-14,-39],
   [-2,-14,-40],
   [-39,4,38,40],
   [-39,12,38,40],
   [-4,-12,-38],
   [-4,-12,-40],
   [-40,6,38,39],
   [-40,10,38,39],
   [-6,-10,-38],
   [-6,-10,-39],
   [-41,1],
   [-41,15],
   [41,-1,-15],
   [-42,3],
   [-42,13],
   [42,-3,-13],
   [-43,5],
   [-43,11],
   [43,-5,-11]]

private def chunk4 : List (List Int) :=
  [[-41,2,42,43],
   [-41,16,42,43],
   [-2,-16,-42],
   [-2,-16,-43],
   [-42,4,41,43],
   [-42,14,41,43],
   [-4,-14,-41],
   [-4,-14,-43],
   [-43,6,41,42],
   [-43,12,41,42],
   [-6,-12,-41],
   [-6,-12,-42],
   [-44,1],
   [-44,17],
   [44,-1,-17],
   [-45,3],
   [-45,15],
   [45,-3,-15],
   [-46,5],
   [-46,13],
   [46,-5,-13],
   [-44,2,45,46],
   [-44,18,45,46],
   [-2,-18,-45]]

private def chunk5 : List (List Int) :=
  [[-2,-18,-46],
   [-45,4,44,46],
   [-45,16,44,46],
   [-4,-16,-44],
   [-4,-16,-46],
   [-46,6,44,45],
   [-46,14,44,45],
   [-6,-14,-44],
   [-6,-14,-45],
   [-47,1],
   [-47,19],
   [47,-1,-19],
   [-48,3],
   [-48,17],
   [48,-3,-17],
   [-49,5],
   [-49,15],
   [49,-5,-15],
   [-47,2,48,49],
   [-47,20,48,49],
   [-2,-20,-48],
   [-2,-20,-49],
   [-48,4,47,49],
   [-48,18,47,49]]

private def chunk6 : List (List Int) :=
  [[-4,-18,-47],
   [-4,-18,-49],
   [-49,6,47,48],
   [-49,16,47,48],
   [-6,-16,-47],
   [-6,-16,-48],
   [-50,1],
   [-50,21],
   [50,-1,-21],
   [-51,3],
   [-51,19],
   [51,-3,-19],
   [-52,5],
   [-52,17],
   [52,-5,-17],
   [-50,2,51,52],
   [-50,22,51,52],
   [-2,-22,-51],
   [-2,-22,-52],
   [-51,4,50,52],
   [-51,20,50,52],
   [-4,-20,-50],
   [-4,-20,-52],
   [-52,6,50,51]]

private def chunk7 : List (List Int) :=
  [[-52,18,50,51],
   [-6,-18,-50],
   [-6,-18,-51],
   [-53,1],
   [-53,23],
   [53,-1,-23],
   [-54,3],
   [-54,21],
   [54,-3,-21],
   [-55,5],
   [-55,19],
   [55,-5,-19],
   [-53,2,54,55],
   [-53,24,54,55],
   [-2,-24,-54],
   [-2,-24,-55],
   [-54,4,53,55],
   [-54,22,53,55],
   [-4,-22,-53],
   [-4,-22,-55],
   [-55,6,53,54],
   [-55,20,53,54],
   [-6,-20,-53],
   [-6,-20,-54]]

private def chunk8 : List (List Int) :=
  [[-56,1],
   [-56,25],
   [56,-1,-25],
   [-57,3],
   [-57,23],
   [57,-3,-23],
   [-58,5],
   [-58,21],
   [58,-5,-21],
   [-56,2,57,58],
   [-56,26,57,58],
   [-2,-26,-57],
   [-2,-26,-58],
   [-57,4,56,58],
   [-57,24,56,58],
   [-4,-24,-56],
   [-4,-24,-58],
   [-58,6,56,57],
   [-58,22,56,57],
   [-6,-22,-56],
   [-6,-22,-57],
   [-59,1],
   [-59,27],
   [59,-1,-27]]

private def chunk9 : List (List Int) :=
  [[-60,3],
   [-60,25],
   [60,-3,-25],
   [-61,5],
   [-61,23],
   [61,-5,-23],
   [-59,2,60,61],
   [-59,28,60,61],
   [-2,-28,-60],
   [-2,-28,-61],
   [-60,4,59,61],
   [-60,26,59,61],
   [-4,-26,-59],
   [-4,-26,-61],
   [-61,6,59,60],
   [-61,24,59,60],
   [-6,-24,-59],
   [-6,-24,-60],
   [-62,3],
   [-62,27],
   [62,-3,-27],
   [-63,5],
   [-63,25],
   [63,-5,-25]]

private def chunk10 : List (List Int) :=
  [[-62,4,63],
   [-62,28,63],
   [-4,-28,-63],
   [-63,6,62],
   [-63,26,62],
   [-6,-26,-62],
   [-64,5],
   [-64,27],
   [64,-5,-27],
   [-64,6],
   [-64,28]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-2] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,3] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-4] := hm 0 22 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-6] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,30,31] := hm 1 3 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-1,-7] := hm 1 6 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,9] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-1,-9] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-3,-7] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-34] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,4,33] := hm 1 18 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-1,-11] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-3,-9] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-5,-7] := hm 2 5 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-36] := hm 2 8 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-35] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-36] := hm 2 17 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h6 hm _s0 v0

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h16 hm _s0 v0

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h20 hm v0 _s0

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h26 hm v0 _s0

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h256 hm arg
  have _s1 : ¬p 30 := fun arg => h257 hm arg
  exact h28 hm _s0 v0 _s1

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h258 hm arg)
  exact h22 hm _s0 v0

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h258 hm arg)
  exact h23 hm _s0 v0

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h252 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h254 hm arg)
  exact h31 hm v0 _s0 _s1

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h252 hm arg)
  exact h36 hm v0 _s0 v1

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h259 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h254 hm arg)
  exact h39 hm v0 _s0 _s1

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h263 hm arg)
  exact h42 hm _s0 v0 _s1

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h263 hm arg)
  have _s1 : ¬p 3 := fun arg => h260 hm arg
  exact h43 hm _s0 _s1 v0

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h265 hm arg)
  exact h35 hm _s0 v0

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h252 hm arg)
  exact h48 hm v0 _s0 v1

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h259 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h266 hm arg)
  exact h51 hm v0 _s0 _s1

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h253 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h254 hm arg)
  exact h54 hm v0 _s0 _s1

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h268 hm arg)
  exact h57 hm _s0 v0 _s1

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h65 hm _s0 _s1 v0

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h271 hm arg
  exact h267 hm _s0 v0

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h17 hm arg)
  have _s2 : p 35 := Classical.byContradiction (fun arg => h268 hm arg)
  exact h66 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h273 hm)

theorem decoded : (numeric data).relabel (decode 2 10) = specification 2 10 [] := by rfl

theorem covered : (specification 2 10 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 10) unsat

#print axioms covered

end Green28R06.Pair02x10

