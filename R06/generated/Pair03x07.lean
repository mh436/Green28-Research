import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x07

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [2],
   [8],
   [-10,9],
   [-12,11],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [-22,21],
   [-24,23],
   [10],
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
   [25,26,27,28],
   [-29,1],
   [-29,9],
   [29,-1,-9],
   [-29,2],
   [-29,10],
   [-30,1],
   [-30,11],
   [30,-1,-11],
   [-31,3],
   [-31,9],
   [31,-3,-9],
   [-30,2,31],
   [-30,12,31],
   [-2,-12,-31],
   [-31,4,30],
   [-31,10,30],
   [-4,-10,-30],
   [-32,1],
   [-32,13]]

private def chunk2 : List (List Int) :=
  [[32,-1,-13],
   [-33,3],
   [-33,11],
   [33,-3,-11],
   [-34,5],
   [-34,9],
   [34,-5,-9],
   [-32,2,33,34],
   [-32,14,33,34],
   [-2,-14,-33],
   [-2,-14,-34],
   [-33,4,32,34],
   [-33,12,32,34],
   [-4,-12,-32],
   [-4,-12,-34],
   [-34,6,32,33],
   [-34,10,32,33],
   [-6,-10,-32],
   [-6,-10,-33],
   [-35,1],
   [-35,15],
   [35,-1,-15],
   [-36,3],
   [-36,13]]

private def chunk3 : List (List Int) :=
  [[36,-3,-13],
   [-37,5],
   [-37,11],
   [37,-5,-11],
   [-38,7],
   [-38,9],
   [38,-7,-9],
   [-35,2,36,37,38],
   [-35,16,36,37,38],
   [-2,-16,-36],
   [-2,-16,-37],
   [-2,-16,-38],
   [-36,4,35,37,38],
   [-36,14,35,37,38],
   [-4,-14,-35],
   [-4,-14,-37],
   [-4,-14,-38],
   [-37,6,35,36,38],
   [-37,12,35,36,38],
   [-6,-12,-35],
   [-6,-12,-36],
   [-6,-12,-38],
   [-38,8,35,36,37],
   [-38,10,35,36,37]]

private def chunk4 : List (List Int) :=
  [[-8,-10,-35],
   [-8,-10,-36],
   [-8,-10,-37],
   [-39,1],
   [-39,17],
   [39,-1,-17],
   [-40,3],
   [-40,15],
   [40,-3,-15],
   [-41,5],
   [-41,13],
   [41,-5,-13],
   [-42,7],
   [-42,11],
   [42,-7,-11],
   [-39,2,40,41,42],
   [-39,18,40,41,42],
   [-2,-18,-40],
   [-2,-18,-41],
   [-2,-18,-42],
   [-40,4,39,41,42],
   [-40,16,39,41,42],
   [-4,-16,-39],
   [-4,-16,-41]]

private def chunk5 : List (List Int) :=
  [[-4,-16,-42],
   [-41,6,39,40,42],
   [-41,14,39,40,42],
   [-6,-14,-39],
   [-6,-14,-40],
   [-6,-14,-42],
   [-42,8,39,40,41],
   [-42,12,39,40,41],
   [-8,-12,-39],
   [-8,-12,-40],
   [-8,-12,-41],
   [-43,1],
   [-43,19],
   [43,-1,-19],
   [-44,3],
   [-44,17],
   [44,-3,-17],
   [-45,5],
   [-45,15],
   [45,-5,-15],
   [-46,7],
   [-46,13],
   [46,-7,-13],
   [-43,2,44,45,46]]

private def chunk6 : List (List Int) :=
  [[-43,20,44,45,46],
   [-2,-20,-44],
   [-2,-20,-45],
   [-2,-20,-46],
   [-44,4,43,45,46],
   [-44,18,43,45,46],
   [-4,-18,-43],
   [-4,-18,-45],
   [-4,-18,-46],
   [-45,6,43,44,46],
   [-45,16,43,44,46],
   [-6,-16,-43],
   [-6,-16,-44],
   [-6,-16,-46],
   [-46,8,43,44,45],
   [-46,14,43,44,45],
   [-8,-14,-43],
   [-8,-14,-44],
   [-8,-14,-45],
   [-47,1],
   [-47,21],
   [47,-1,-21],
   [-48,3],
   [-48,19]]

private def chunk7 : List (List Int) :=
  [[48,-3,-19],
   [-49,5],
   [-49,17],
   [49,-5,-17],
   [-50,7],
   [-50,15],
   [50,-7,-15],
   [-47,2,48,49,50],
   [-47,22,48,49,50],
   [-2,-22,-48],
   [-2,-22,-49],
   [-2,-22,-50],
   [-48,4,47,49,50],
   [-48,20,47,49,50],
   [-4,-20,-47],
   [-4,-20,-49],
   [-4,-20,-50],
   [-49,6,47,48,50],
   [-49,18,47,48,50],
   [-6,-18,-47],
   [-6,-18,-48],
   [-6,-18,-50],
   [-50,8,47,48,49],
   [-50,16,47,48,49]]

private def chunk8 : List (List Int) :=
  [[-8,-16,-47],
   [-8,-16,-48],
   [-8,-16,-49],
   [-51,1],
   [-51,23],
   [51,-1,-23],
   [-52,3],
   [-52,21],
   [52,-3,-21],
   [-53,5],
   [-53,19],
   [53,-5,-19],
   [-54,7],
   [-54,17],
   [54,-7,-17],
   [-51,2,52,53,54],
   [-51,24,52,53,54],
   [-2,-24,-52],
   [-2,-24,-53],
   [-2,-24,-54],
   [-52,4,51,53,54],
   [-52,22,51,53,54],
   [-4,-22,-51],
   [-4,-22,-53]]

private def chunk9 : List (List Int) :=
  [[-4,-22,-54],
   [-53,6,51,52,54],
   [-53,20,51,52,54],
   [-6,-20,-51],
   [-6,-20,-52],
   [-6,-20,-54],
   [-54,8,51,52,53],
   [-54,18,51,52,53],
   [-8,-18,-51],
   [-8,-18,-52],
   [-8,-18,-53],
   [-55,3],
   [-55,23],
   [55,-3,-23],
   [-56,5],
   [-56,21],
   [56,-5,-21],
   [-57,7],
   [-57,19],
   [57,-7,-19],
   [-55,4,56,57],
   [-55,24,56,57],
   [-4,-24,-56],
   [-4,-24,-57]]

private def chunk10 : List (List Int) :=
  [[-56,6,55,57],
   [-56,22,55,57],
   [-6,-22,-55],
   [-6,-22,-57],
   [-57,8,55,56],
   [-57,20,55,56],
   [-8,-20,-55],
   [-8,-20,-56],
   [-58,5],
   [-58,23],
   [58,-5,-23],
   [-59,7],
   [-59,21],
   [59,-7,-21],
   [-58,6,59],
   [-58,24,59],
   [-6,-24,-59],
   [-59,8,58],
   [-59,22,58],
   [-8,-22,-58],
   [-60,7],
   [-60,23],
   [60,-7,-23],
   [-60,8]]

private def chunk11 : List (List Int) :=
  [[-60,24]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-2] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,3] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-4] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,5] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-6] := hm 0 23 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-8] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,26,27,28] := hm 1 4 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-1,-9] := hm 1 7 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-1,-11] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-3,-9] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-31] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-30] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-1,-13] := hm 2 0 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-5,-9] := hm 2 6 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-33] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-34] := hm 2 10 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-32] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-33] := hm 2 18 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-1,-15] := hm 2 21 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-5,-11] := hm 3 3 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-7,-9] := hm 3 6 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-36] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-37] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-38] := hm 3 11 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-38] := hm 3 16 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-38] := hm 3 21 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-35] := hm 4 0 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-36] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-37] := hm 4 2 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,17] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-17] := hm 4 5 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,15] := hm 4 7 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-7,-11] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,18,40,41,42] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-41] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-42] := hm 4 19 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,6,39,40,42] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,14,39,40,42] := hm 5 2 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,12,39,40,41] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-39] := hm 5 8 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-41] := hm 5 10 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-19] := hm 5 13 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,17] := hm 5 15 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,15] := hm 5 18 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-7,-13] := hm 5 22 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,20,44,45,46] := hm 6 0 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-44] := hm 6 1 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-46] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,4,43,45,46] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,18,43,45,46] := hm 6 5 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,14,43,44,45] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-43] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-44] := hm 6 17 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,21] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-21] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,3] := hm 6 22 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-19] := hm 7 0 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,17] := hm 7 2 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,15] := hm 7 5 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,22,48,49,50] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-48] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-49] := hm 7 10 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47,49,50] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,20,47,49,50] := hm 7 13 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,6,47,48,50] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,18,47,48,50] := hm 7 18 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-23] := hm 8 5 _ rfl

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-21] := hm 8 8 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5,-19] := hm 8 11 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7,-17] := hm 8 14 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-52] := hm 8 17 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 8 19 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-51] := hm 8 22 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-51] := hm 9 3 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-23] := hm 9 13 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,21] := hm 9 15 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,19] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7,-19] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,56,57] := hm 9 20 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24,-56] := hm 9 22 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24,-57] := hm 9 23 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-55] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-56] := hm 10 7 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-5,-23] := hm 10 10 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,21] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7,-21] := hm 10 13 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,6,59] := hm 10 14 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-59] := hm 10 16 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-58] := hm 10 19 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-7,-23] := hm 10 22 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h7 hm _s0 v0

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h14 hm _s0 v0

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h18 hm v0 _s0

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h27 hm v0 _s0

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,27] := by
  intro v0 v1
  have _s0 : ¬p 24 := fun arg => h270 hm arg
  have _s1 : ¬p 27 := fun arg => h271 hm arg
  exact h29 hm _s0 v0 v1 _s1

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h266 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h268 hm arg)
  exact h32 hm v0 _s0 _s1

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h266 hm arg)
  exact h37 hm v0 _s0 v1

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h268 hm arg)
  exact h40 hm v0 v1 _s0

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-31] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h43 hm _s0 v0 v1

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h46 hm v0 _s0 v1

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h266 hm arg)
  exact h49 hm v0 _s0 v1

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h268 hm arg)
  exact h55 hm v0 v1 _s0

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-33] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h58 hm _s0 v0 v1

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h59 hm _s0 v0 v1

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h66 hm v0 _s0 v1

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-33] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h67 hm v0 _s0 v1

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h266 hm arg)
  exact h70 hm v0 _s0 v1

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h267 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h268 hm arg)
  exact h79 hm v0 _s0 _s1

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-36] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h82 hm _s0 v0 v1

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h83 hm _s0 v0 v1

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h285 hm arg)
  exact h84 hm _s0 v0 _s1

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h285 hm arg)
  exact h89 hm v0 v1 _s0

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h285 hm arg)
  exact h94 hm v0 v1 _s0

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h97 hm _s0 _s1 v0

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h291 hm arg
  exact h284 hm _s0 v0

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h98 hm _s0 _s1 v0

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h99 hm _s0 _s1 v0

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h266 hm arg)
  exact h102 hm v0 _s0 v1

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h292 hm arg
  exact h104 hm v0 _s0

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h267 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,18,41,42] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 39 := fun arg => h296 hm arg
  exact h113 hm v0 v1 _s0 v2 v3

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h115 hm _s0 v0 v1

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h116 hm _s0 v0 v1

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,6,39,42] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 39 := fun arg => h296 hm arg
  exact h122 hm v0 v1 v2 _s0 v3

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,14,39,42] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 39 := fun arg => h296 hm arg
  exact h123 hm v0 v1 v2 _s0 v3

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,12,39,41] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 39 := fun arg => h296 hm arg
  exact h128 hm v0 v1 v2 _s0 v3

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-39] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-41] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h266 hm arg)
  exact h134 hm v0 _s0 v1

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h292 hm arg
  exact h139 hm v0 _s0

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h267 hm arg)
  exact h143 hm v0 _s0 v1

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,20,44,46] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 44 := fun arg => h307 hm arg
  exact h145 hm v0 v1 v2 _s0 v3

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h146 hm _s0 v0 v1

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h148 hm _s0 v0 v1

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,4,43,46] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 44 := fun arg => h307 hm arg
  exact h149 hm v0 v1 v2 _s0 v3

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,18,43,46] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 44 := fun arg => h307 hm arg
  exact h150 hm v0 v1 v2 _s0 v3

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,14,43,44] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 44 := fun arg => h307 hm arg
  exact h160 hm v0 v1 v2 v3 _s0

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-43] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h161 hm _s0 v0 v1

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-44] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h162 hm _s0 v0 v1

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h266 hm arg)
  exact h166 hm v0 _s0 v1

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h292 hm arg
  exact h174 hm v0 _s0

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,22,48,49] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h318 hm arg
  exact h177 hm v0 v1 v2 v3 _s0

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47,49] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h318 hm arg
  exact h181 hm v0 v1 v2 v3 _s0

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,20,47,49] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h318 hm arg
  exact h182 hm v0 v1 v2 v3 _s0

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,6,47,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h318 hm arg
  exact h186 hm v0 v1 v2 v3 _s0

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,18,47,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h318 hm arg
  exact h187 hm v0 v1 v2 v3 _s0

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h266 hm arg)
  have _s1 : p 22 := Classical.byContradiction (fun arg => h269 hm arg)
  exact h198 hm v0 _s0 _s1

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h267 hm arg)
  exact h207 hm v0 _s0 v1

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h210 hm _s0 _s1 v0

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h211 hm _s0 _s1 v0

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h212 hm _s0 _s1 v0

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 53 := fun arg => h330 hm arg
  exact h327 hm _s0 v0

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h331 hm arg
  exact h11 hm v0 _s0

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h331 hm arg
  exact h101 hm v0 _s0

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h331 hm arg
  exact h136 hm v0 _s0

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h331 hm arg
  exact h171 hm v0 _s0

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 50 := Classical.byContradiction (fun arg => h326 hm arg)
  exact h215 hm v0 v1 _s0

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 50 := Classical.byContradiction (fun arg => h326 hm arg)
  exact h220 hm v0 v1 _s0

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3] := by
  intro v0 v1
  have _s0 : p 22 := Classical.byContradiction (fun arg => h269 hm arg)
  exact h230 hm v0 v1 _s0

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h267 hm arg)
  exact h236 hm v0 _s0 v1

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-56] := by
  intro v0 v1
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h239 hm v0 _s0 v1

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-57] := by
  intro v0 v1
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h240 hm v0 _s0 v1

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-55] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-56] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-5] := by
  intro v0 v1
  have _s0 : p 22 := Classical.byContradiction (fun arg => h269 hm arg)
  exact h251 hm v0 v1 _s0

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h267 hm arg)
  exact h254 hm v0 _s0 v1

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-59] := by
  intro v0 v1
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h257 hm v0 _s0 v1

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-58] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h260 hm _s0 v0 v1

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h267 hm arg)
  have _s1 : p 22 := Classical.byContradiction (fun arg => h269 hm arg)
  exact h263 hm v0 _s0 _s1

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : ¬p 51 := fun arg => h328 hm arg
  have _s1 : ¬p 48 := fun arg => h335 hm arg
  have _s2 : p 46 := Classical.byContradiction (fun arg => h317 hm arg v0)
  have _s3 : ¬p 2 := fun arg => h201 hm _s0 arg v0
  have _s4 : ¬p 25 := fun arg => h20 hm arg _s3
  have _s5 : ¬p 47 := fun arg => h167 hm arg _s3
  have _s6 : p 26 := Classical.byContradiction (fun arg => h272 hm _s4 arg)
  have _s7 : p 21 := Classical.byContradiction (fun arg => h319 hm _s2 arg _s5 _s1)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h23 hm _s6 arg)
  have _s9 : ¬p 57 := fun arg => h347 hm _s7 arg
  exact h344 hm _s9 _s8

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h349 hm arg
  exact h13 hm v0 _s0

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h349 hm arg
  exact h165 hm v0 _s0

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h349 hm arg
  exact h232 hm v0 _s0

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h349 hm arg
  exact h253 hm v0 _s0

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h335 hm arg
  have _s1 : ¬p 46 := fun arg => h351 hm arg
  have _s2 : ¬p 55 := fun arg => h352 hm arg
  have _s3 : p 2 := Classical.byContradiction (fun arg => h20 hm v0 arg)
  have _s4 : ¬p 3 := fun arg => h21 hm v0 arg
  have _s5 : p 54 := Classical.byContradiction (fun arg => h338 hm arg _s3)
  have _s6 : ¬p 47 := fun arg => h322 hm arg _s4 _s1 _s0
  have _s7 : p 56 := Classical.byContradiction (fun arg => h237 hm _s5 _s4 _s2 arg)
  have _s8 : ¬p 18 := fun arg => h169 hm _s6 _s3 arg
  exact h235 hm _s7 _s8

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : ¬p 25 := fun arg => h354 hm arg
  exact h272 hm _s0 v0

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 26 := Classical.byContradiction (fun arg => h355 hm arg)
  exact h23 hm _s0 v0

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 26 := Classical.byContradiction (fun arg => h355 hm arg)
  exact h24 hm _s0 v0

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h279 hm v0 _s0

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h356 hm arg)
  have _s1 : ¬p 36 := fun arg => h294 hm arg
  exact h76 hm _s1 _s0 v0

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h356 hm arg)
  have _s1 : ¬p 52 := fun arg => h329 hm arg
  exact h204 hm _s1 _s0 v0

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h344 hm v0 _s0

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 57 := Classical.byContradiction (fun arg => h361 hm arg)
  have _s1 : ¬p 5 := fun arg => h357 hm arg
  have _s2 : ¬p 58 := fun arg => h353 hm arg
  exact h255 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h362 hm)

theorem decoded : (numeric data).relabel (decode 3 7) = specification 3 7 [] := by rfl

theorem covered : (specification 3 7 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 7) unsat

#print axioms covered

end Green28R06.Pair03x07

