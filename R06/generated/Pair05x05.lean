import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x05

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [2],
   [12],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [-22,21],
   [-24,23],
   [14],
   [24],
   [-25,1],
   [-25,-2],
   [25,-1,2],
   [-26,3],
   [-26,-4],
   [26,-3,4],
   [-27,5],
   [-27,-6]]

private def chunk1 : List (List Int) :=
  [[27,-5,6],
   [-28,7],
   [-28,-8],
   [28,-7,8],
   [-29,9],
   [-29,-10],
   [29,-9,10],
   [-30,11],
   [-30,-12],
   [30,-11,12],
   [25,26,27,28,29,30],
   [-31,1],
   [-31,13],
   [31,-1,-13],
   [-31,2],
   [-31,14],
   [-32,1],
   [-32,15],
   [32,-1,-15],
   [-33,3],
   [-33,13],
   [33,-3,-13],
   [-32,2,33],
   [-32,16,33]]

private def chunk2 : List (List Int) :=
  [[-2,-16,-33],
   [-33,4,32],
   [-33,14,32],
   [-4,-14,-32],
   [-34,1],
   [-34,17],
   [34,-1,-17],
   [-35,3],
   [-35,15],
   [35,-3,-15],
   [-36,5],
   [-36,13],
   [36,-5,-13],
   [-34,2,35,36],
   [-34,18,35,36],
   [-2,-18,-35],
   [-2,-18,-36],
   [-35,4,34,36],
   [-35,16,34,36],
   [-4,-16,-34],
   [-4,-16,-36],
   [-36,6,34,35],
   [-36,14,34,35],
   [-6,-14,-34]]

private def chunk3 : List (List Int) :=
  [[-6,-14,-35],
   [-37,1],
   [-37,19],
   [37,-1,-19],
   [-38,3],
   [-38,17],
   [38,-3,-17],
   [-39,5],
   [-39,15],
   [39,-5,-15],
   [-40,7],
   [-40,13],
   [40,-7,-13],
   [-37,2,38,39,40],
   [-37,20,38,39,40],
   [-2,-20,-38],
   [-2,-20,-39],
   [-2,-20,-40],
   [-38,4,37,39,40],
   [-38,18,37,39,40],
   [-4,-18,-37],
   [-4,-18,-39],
   [-4,-18,-40],
   [-39,6,37,38,40]]

private def chunk4 : List (List Int) :=
  [[-39,16,37,38,40],
   [-6,-16,-37],
   [-6,-16,-38],
   [-6,-16,-40],
   [-40,8,37,38,39],
   [-40,14,37,38,39],
   [-8,-14,-37],
   [-8,-14,-38],
   [-8,-14,-39],
   [-41,1],
   [-41,21],
   [41,-1,-21],
   [-42,3],
   [-42,19],
   [42,-3,-19],
   [-43,5],
   [-43,17],
   [43,-5,-17],
   [-44,7],
   [-44,15],
   [44,-7,-15],
   [-45,9],
   [-45,13],
   [45,-9,-13]]

private def chunk5 : List (List Int) :=
  [[-41,2,42,43,44,45],
   [-41,22,42,43,44,45],
   [-2,-22,-42],
   [-2,-22,-43],
   [-2,-22,-44],
   [-2,-22,-45],
   [-42,4,41,43,44,45],
   [-42,20,41,43,44,45],
   [-4,-20,-41],
   [-4,-20,-43],
   [-4,-20,-44],
   [-4,-20,-45],
   [-43,6,41,42,44,45],
   [-43,18,41,42,44,45],
   [-6,-18,-41],
   [-6,-18,-42],
   [-6,-18,-44],
   [-6,-18,-45],
   [-44,8,41,42,43,45],
   [-44,16,41,42,43,45],
   [-8,-16,-41],
   [-8,-16,-42],
   [-8,-16,-43],
   [-8,-16,-45]]

private def chunk6 : List (List Int) :=
  [[-45,10,41,42,43,44],
   [-45,14,41,42,43,44],
   [-10,-14,-41],
   [-10,-14,-42],
   [-10,-14,-43],
   [-10,-14,-44],
   [-46,1],
   [-46,23],
   [46,-1,-23],
   [-47,3],
   [-47,21],
   [47,-3,-21],
   [-48,5],
   [-48,19],
   [48,-5,-19],
   [-49,7],
   [-49,17],
   [49,-7,-17],
   [-50,9],
   [-50,15],
   [50,-9,-15],
   [-51,11],
   [-51,13],
   [51,-11,-13]]

private def chunk7 : List (List Int) :=
  [[-46,2,47,48,49,50,51],
   [-46,24,47,48,49,50,51],
   [-2,-24,-47],
   [-2,-24,-48],
   [-2,-24,-49],
   [-2,-24,-50],
   [-2,-24,-51],
   [-47,4,46,48,49,50,51],
   [-47,22,46,48,49,50,51],
   [-4,-22,-46],
   [-4,-22,-48],
   [-4,-22,-49],
   [-4,-22,-50],
   [-4,-22,-51],
   [-48,6,46,47,49,50,51],
   [-48,20,46,47,49,50,51],
   [-6,-20,-46],
   [-6,-20,-47],
   [-6,-20,-49],
   [-6,-20,-50],
   [-6,-20,-51],
   [-49,8,46,47,48,50,51],
   [-49,18,46,47,48,50,51],
   [-8,-18,-46]]

private def chunk8 : List (List Int) :=
  [[-8,-18,-47],
   [-8,-18,-48],
   [-8,-18,-50],
   [-8,-18,-51],
   [-50,10,46,47,48,49,51],
   [-50,16,46,47,48,49,51],
   [-10,-16,-46],
   [-10,-16,-47],
   [-10,-16,-48],
   [-10,-16,-49],
   [-10,-16,-51],
   [-51,12,46,47,48,49,50],
   [-51,14,46,47,48,49,50],
   [-12,-14,-46],
   [-12,-14,-47],
   [-12,-14,-48],
   [-12,-14,-49],
   [-12,-14,-50],
   [-52,3],
   [-52,23],
   [52,-3,-23],
   [-53,5],
   [-53,21],
   [53,-5,-21]]

private def chunk9 : List (List Int) :=
  [[-54,7],
   [-54,19],
   [54,-7,-19],
   [-55,9],
   [-55,17],
   [55,-9,-17],
   [-56,11],
   [-56,15],
   [56,-11,-15],
   [-52,4,53,54,55,56],
   [-52,24,53,54,55,56],
   [-4,-24,-53],
   [-4,-24,-54],
   [-4,-24,-55],
   [-4,-24,-56],
   [-53,6,52,54,55,56],
   [-53,22,52,54,55,56],
   [-6,-22,-52],
   [-6,-22,-54],
   [-6,-22,-55],
   [-6,-22,-56],
   [-54,8,52,53,55,56],
   [-54,20,52,53,55,56],
   [-8,-20,-52]]

private def chunk10 : List (List Int) :=
  [[-8,-20,-53],
   [-8,-20,-55],
   [-8,-20,-56],
   [-55,10,52,53,54,56],
   [-55,18,52,53,54,56],
   [-10,-18,-52],
   [-10,-18,-53],
   [-10,-18,-54],
   [-10,-18,-56],
   [-56,12,52,53,54,55],
   [-56,16,52,53,54,55],
   [-12,-16,-52],
   [-12,-16,-53],
   [-12,-16,-54],
   [-12,-16,-55],
   [-57,5],
   [-57,23],
   [57,-5,-23],
   [-58,7],
   [-58,21],
   [58,-7,-21],
   [-59,9],
   [-59,19],
   [59,-9,-19]]

private def chunk11 : List (List Int) :=
  [[-60,11],
   [-60,17],
   [60,-11,-17],
   [-57,6,58,59,60],
   [-57,24,58,59,60],
   [-6,-24,-58],
   [-6,-24,-59],
   [-6,-24,-60],
   [-58,8,57,59,60],
   [-58,22,57,59,60],
   [-8,-22,-57],
   [-8,-22,-59],
   [-8,-22,-60],
   [-59,10,57,58,60],
   [-59,20,57,58,60],
   [-10,-20,-57],
   [-10,-20,-58],
   [-10,-20,-60],
   [-60,12,57,58,59],
   [-60,18,57,58,59],
   [-12,-18,-57],
   [-12,-18,-58],
   [-12,-18,-59],
   [-61,7]]

private def chunk12 : List (List Int) :=
  [[-61,23],
   [61,-7,-23],
   [-62,9],
   [-62,21],
   [62,-9,-21],
   [-63,11],
   [-63,19],
   [63,-11,-19],
   [-61,8,62,63],
   [-61,24,62,63],
   [-8,-24,-62],
   [-8,-24,-63],
   [-62,10,61,63],
   [-62,22,61,63],
   [-10,-22,-61],
   [-10,-22,-63],
   [-63,12,61,62],
   [-63,20,61,62],
   [-12,-20,-61],
   [-12,-20,-62],
   [-64,9],
   [-64,23],
   [64,-9,-23],
   [-65,11]]

private def chunk13 : List (List Int) :=
  [[-65,21],
   [65,-11,-21],
   [-64,10,65],
   [-64,24,65],
   [-10,-24,-65],
   [-65,12,64],
   [-65,22,64],
   [-12,-22,-64],
   [-66,11],
   [-66,23],
   [66,-11,-23],
   [-66,12],
   [-66,24]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-2] := hm 0 17 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-12] := hm 1 8 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,26,27,28,29,30] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-1,-13] := hm 1 13 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-1,-15] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-3,-13] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-33] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-32] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-1,-17] := hm 2 6 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-5,-13] := hm 2 12 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-35] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-36] := hm 2 16 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-34] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-35] := hm 3 0 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-19] := hm 3 3 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-7,-13] := hm 3 12 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-38] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-39] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-40] := hm 3 17 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-37] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-38] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-39] := hm 4 8 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-21] := hm 4 11 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-9,-13] := hm 4 23 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-42] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-43] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-44] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-45] := hm 5 5 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-41] := hm 6 2 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-42] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-43] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-44] := hm 6 5 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-23] := hm 6 8 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-11,-13] := hm 6 23 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-47] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-48] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-49] := hm 7 4 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-50] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-51] := hm 7 6 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h9 hm _s0 v0

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h14 hm _s0 v0

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h18 hm v0 _s0

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h33 hm v0 _s0

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,27,28,29] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 24 := fun arg => h330 hm arg
  have _s1 : ¬p 29 := fun arg => h331 hm arg
  exact h35 hm _s0 v0 v1 v2 v3 _s1

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h326 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h328 hm arg)
  exact h38 hm v0 _s0 _s1

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h326 hm arg)
  exact h43 hm v0 _s0 v1

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h328 hm arg)
  exact h46 hm v0 v1 _s0

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-33] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h49 hm _s0 v0 v1

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h52 hm v0 _s0 v1

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h326 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h328 hm arg)
  exact h61 hm v0 v1 _s0

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-35] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h64 hm _s0 v0 v1

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-36] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h65 hm _s0 v0 v1

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h72 hm v0 _s0 v1

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-35] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h73 hm v0 _s0 v1

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h326 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h328 hm arg)
  exact h85 hm v0 v1 _s0

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h88 hm _s0 v0 v1

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h89 hm _s0 v0 v1

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h90 hm _s0 v0 v1

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-37] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h103 hm v0 _s0 v1

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h104 hm v0 _s0 v1

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-39] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h105 hm v0 _s0 v1

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h326 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h328 hm arg)
  exact h120 hm v0 v1 _s0

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h123 hm _s0 v0 v1

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h124 hm _s0 v0 v1

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h125 hm _s0 v0 v1

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-41] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h147 hm v0 _s0 v1

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h148 hm v0 _s0 v1

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-43] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h149 hm v0 _s0 v1

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-44] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h150 hm v0 _s0 v1

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h326 hm arg)
  have _s1 : p 22 := Classical.byContradiction (fun arg => h329 hm arg)
  exact h153 hm v0 _s0 _s1

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h327 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h328 hm arg)
  exact h168 hm v0 _s0 _s1

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h171 hm _s0 _s1 v0

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h172 hm _s0 _s1 v0

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h173 hm _s0 _s1 v0

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h174 hm _s0 _s1 v0

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  have _s2 : p 50 := Classical.byContradiction (fun arg => h363 hm arg)
  exact h175 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h368 hm)

theorem decoded : (numeric data).relabel (decode 5 5) = specification 5 5 [] := by rfl

theorem covered : (specification 5 5 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 5) unsat

#print axioms covered

end Green28R06.Pair05x05

