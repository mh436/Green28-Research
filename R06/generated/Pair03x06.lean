import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x06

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
   [10],
   [22],
   [-23,1],
   [-23,-2],
   [23,-1,2],
   [-24,3],
   [-24,-4],
   [24,-3,4],
   [-25,5],
   [-25,-6],
   [25,-5,6]]

private def chunk1 : List (List Int) :=
  [[-26,7],
   [-26,-8],
   [26,-7,8],
   [23,24,25,26],
   [-27,1],
   [-27,9],
   [27,-1,-9],
   [-27,2],
   [-27,10],
   [-28,1],
   [-28,11],
   [28,-1,-11],
   [-29,3],
   [-29,9],
   [29,-3,-9],
   [-28,2,29],
   [-28,12,29],
   [-2,-12,-29],
   [-29,4,28],
   [-29,10,28],
   [-4,-10,-28],
   [-30,1],
   [-30,13],
   [30,-1,-13]]

private def chunk2 : List (List Int) :=
  [[-31,3],
   [-31,11],
   [31,-3,-11],
   [-32,5],
   [-32,9],
   [32,-5,-9],
   [-30,2,31,32],
   [-30,14,31,32],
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
   [34,-3,-13]]

private def chunk3 : List (List Int) :=
  [[-35,5],
   [-35,11],
   [35,-5,-11],
   [-36,7],
   [-36,9],
   [36,-7,-9],
   [-33,2,34,35,36],
   [-33,16,34,35,36],
   [-2,-16,-34],
   [-2,-16,-35],
   [-2,-16,-36],
   [-34,4,33,35,36],
   [-34,14,33,35,36],
   [-4,-14,-33],
   [-4,-14,-35],
   [-4,-14,-36],
   [-35,6,33,34,36],
   [-35,12,33,34,36],
   [-6,-12,-33],
   [-6,-12,-34],
   [-6,-12,-36],
   [-36,8,33,34,35],
   [-36,10,33,34,35],
   [-8,-10,-33]]

private def chunk4 : List (List Int) :=
  [[-8,-10,-34],
   [-8,-10,-35],
   [-37,1],
   [-37,17],
   [37,-1,-17],
   [-38,3],
   [-38,15],
   [38,-3,-15],
   [-39,5],
   [-39,13],
   [39,-5,-13],
   [-40,7],
   [-40,11],
   [40,-7,-11],
   [-37,2,38,39,40],
   [-37,18,38,39,40],
   [-2,-18,-38],
   [-2,-18,-39],
   [-2,-18,-40],
   [-38,4,37,39,40],
   [-38,16,37,39,40],
   [-4,-16,-37],
   [-4,-16,-39],
   [-4,-16,-40]]

private def chunk5 : List (List Int) :=
  [[-39,6,37,38,40],
   [-39,14,37,38,40],
   [-6,-14,-37],
   [-6,-14,-38],
   [-6,-14,-40],
   [-40,8,37,38,39],
   [-40,12,37,38,39],
   [-8,-12,-37],
   [-8,-12,-38],
   [-8,-12,-39],
   [-41,1],
   [-41,19],
   [41,-1,-19],
   [-42,3],
   [-42,17],
   [42,-3,-17],
   [-43,5],
   [-43,15],
   [43,-5,-15],
   [-44,7],
   [-44,13],
   [44,-7,-13],
   [-41,2,42,43,44],
   [-41,20,42,43,44]]

private def chunk6 : List (List Int) :=
  [[-2,-20,-42],
   [-2,-20,-43],
   [-2,-20,-44],
   [-42,4,41,43,44],
   [-42,18,41,43,44],
   [-4,-18,-41],
   [-4,-18,-43],
   [-4,-18,-44],
   [-43,6,41,42,44],
   [-43,16,41,42,44],
   [-6,-16,-41],
   [-6,-16,-42],
   [-6,-16,-44],
   [-44,8,41,42,43],
   [-44,14,41,42,43],
   [-8,-14,-41],
   [-8,-14,-42],
   [-8,-14,-43],
   [-45,1],
   [-45,21],
   [45,-1,-21],
   [-46,3],
   [-46,19],
   [46,-3,-19]]

private def chunk7 : List (List Int) :=
  [[-47,5],
   [-47,17],
   [47,-5,-17],
   [-48,7],
   [-48,15],
   [48,-7,-15],
   [-45,2,46,47,48],
   [-45,22,46,47,48],
   [-2,-22,-46],
   [-2,-22,-47],
   [-2,-22,-48],
   [-46,4,45,47,48],
   [-46,20,45,47,48],
   [-4,-20,-45],
   [-4,-20,-47],
   [-4,-20,-48],
   [-47,6,45,46,48],
   [-47,18,45,46,48],
   [-6,-18,-45],
   [-6,-18,-46],
   [-6,-18,-48],
   [-48,8,45,46,47],
   [-48,16,45,46,47],
   [-8,-16,-45]]

private def chunk8 : List (List Int) :=
  [[-8,-16,-46],
   [-8,-16,-47],
   [-49,3],
   [-49,21],
   [49,-3,-21],
   [-50,5],
   [-50,19],
   [50,-5,-19],
   [-51,7],
   [-51,17],
   [51,-7,-17],
   [-49,4,50,51],
   [-49,22,50,51],
   [-4,-22,-50],
   [-4,-22,-51],
   [-50,6,49,51],
   [-50,20,49,51],
   [-6,-20,-49],
   [-6,-20,-51],
   [-51,8,49,50],
   [-51,18,49,50],
   [-8,-18,-49],
   [-8,-18,-50],
   [-52,5]]

private def chunk9 : List (List Int) :=
  [[-52,21],
   [52,-5,-21],
   [-53,7],
   [-53,19],
   [53,-7,-19],
   [-52,6,53],
   [-52,22,53],
   [-6,-22,-53],
   [-53,8,52],
   [-53,20,52],
   [-8,-20,-52],
   [-54,7],
   [-54,21],
   [54,-7,-21],
   [-54,8],
   [-54,22]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,-2] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,3] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-4] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,5] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-6] := hm 0 22 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-8] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,24,25,26] := hm 1 3 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-1,-9] := hm 1 6 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,11] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-1,-11] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-3,-9] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-29] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,4,28] := hm 1 18 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-28] := hm 1 20 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,13] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-1,-13] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-3,-11] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,5] := hm 2 3 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-5,-9] := hm 2 5 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-31] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-32] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,12,30,32] := hm 2 11 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-30] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-31] := hm 2 17 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-1,-15] := hm 2 20 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-3,-13] := hm 2 23 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-5,-11] := hm 3 2 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-7,-9] := hm 3 5 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-34] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-35] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-36] := hm 3 10 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-36] := hm 3 15 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-36] := hm 3 20 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-33] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-34] := hm 4 0 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-35] := hm 4 1 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-17] := hm 4 4 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,15] := hm 4 6 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,5] := hm 4 8 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-7,-11] := hm 4 13 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,18,38,39,40] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-39] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-40] := hm 4 18 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,6,37,38,40] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,14,37,38,40] := hm 5 1 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,12,37,38,39] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-37] := hm 5 7 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-39] := hm 5 9 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,19] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-19] := hm 5 12 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,15] := hm 5 17 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,13] := hm 5 20 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-7,-13] := hm 5 21 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,20,42,43,44] := hm 5 23 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-42] := hm 6 0 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-44] := hm 6 2 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,4,41,43,44] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,18,41,43,44] := hm 6 4 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,14,41,42,43] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-41] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-42] := hm 6 16 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-21] := hm 6 20 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,-19] := hm 6 23 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5,-17] := hm 7 2 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,15] := hm 7 4 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-46] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-47] := hm 7 9 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-20,-45] := hm 7 13 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-45] := hm 7 18 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,3] := hm 8 2 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-21] := hm 8 4 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,19] := hm 8 6 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5,-19] := hm 8 7 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,17] := hm 8 9 _ rfl

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-7,-17] := hm 8 10 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,4,50,51] := hm 8 11 _ rfl

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-50] := hm 8 13 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-51] := hm 8 14 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,6,49,51] := hm 8 15 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-49] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-50] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,5] := hm 8 23 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5,-21] := hm 9 1 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,19] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-7,-19] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,6,53] := hm 9 5 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-22,-53] := hm 9 7 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-52] := hm 9 10 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7,-21] := hm 9 13 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h7 hm _s0 v0

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h13 hm _s0 v0

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h17 hm v0 _s0

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h26 hm v0 _s0

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,25] := by
  intro v0 v1
  have _s0 : ¬p 22 := fun arg => h237 hm arg
  have _s1 : ¬p 25 := fun arg => h238 hm arg
  exact h28 hm _s0 v0 v1 _s1

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h233 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h235 hm arg)
  exact h31 hm v0 _s0 _s1

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h233 hm arg)
  exact h36 hm v0 _s0 v1

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h235 hm arg)
  exact h39 hm v0 v1 _s0

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-29] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h42 hm _s0 v0 v1

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h45 hm v0 _s0 v1

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h233 hm arg)
  exact h48 hm v0 _s0 v1

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h235 hm arg)
  exact h54 hm v0 v1 _s0

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-31] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h57 hm _s0 v0 v1

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h58 hm _s0 v0 v1

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h65 hm v0 _s0 v1

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-31] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h66 hm v0 _s0 v1

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h233 hm arg)
  exact h69 hm v0 _s0 v1

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h234 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h235 hm arg)
  exact h78 hm v0 _s0 _s1

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-34] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h81 hm _s0 v0 v1

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-35] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h82 hm _s0 v0 v1

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h252 hm arg)
  exact h83 hm _s0 v0 _s1

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h252 hm arg)
  exact h88 hm v0 v1 _s0

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h252 hm arg)
  exact h93 hm v0 v1 _s0

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h96 hm _s0 _s1 v0

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h258 hm arg
  exact h251 hm _s0 v0

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h97 hm _s0 _s1 v0

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h98 hm _s0 _s1 v0

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h233 hm arg)
  exact h101 hm v0 _s0 v1

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h259 hm arg
  exact h103 hm v0 _s0

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h234 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,18,39,40] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 37 := fun arg => h263 hm arg
  exact h112 hm v0 v1 _s0 v2 v3

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h114 hm _s0 v0 v1

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h115 hm _s0 v0 v1

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,6,37,40] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 37 := fun arg => h263 hm arg
  exact h121 hm v0 v1 v2 _s0 v3

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,14,37,40] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 37 := fun arg => h263 hm arg
  exact h122 hm v0 v1 v2 _s0 v3

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,12,37,39] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 37 := fun arg => h263 hm arg
  exact h127 hm v0 v1 v2 _s0 v3

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-37] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-39] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h233 hm arg)
  exact h133 hm v0 _s0 v1

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h259 hm arg
  exact h138 hm v0 _s0

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h234 hm arg)
  exact h142 hm v0 _s0 v1

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,20,42,44] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 42 := fun arg => h274 hm arg
  exact h144 hm v0 v1 v2 _s0 v3

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h145 hm _s0 v0 v1

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h147 hm _s0 v0 v1

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,4,41,44] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 42 := fun arg => h274 hm arg
  exact h148 hm v0 v1 v2 _s0 v3

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,18,41,44] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 42 := fun arg => h274 hm arg
  exact h149 hm v0 v1 v2 _s0 v3

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,14,41,42] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 42 := fun arg => h274 hm arg
  exact h159 hm v0 v1 v2 v3 _s0

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-41] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h160 hm _s0 v0 v1

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-42] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h161 hm _s0 v0 v1

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h233 hm arg)
  have _s1 : p 20 := Classical.byContradiction (fun arg => h236 hm arg)
  exact h165 hm v0 _s0 _s1

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h259 hm arg
  exact h173 hm v0 _s0

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h177 hm _s0 _s1 v0

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h178 hm _s0 _s1 v0

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-20] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h284 hm arg)
  exact h182 hm v0 v1 _s0

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h284 hm arg)
  exact h187 hm v0 v1 _s0

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3] := by
  intro v0 v1
  have _s0 : p 20 := Classical.byContradiction (fun arg => h236 hm arg)
  exact h197 hm v0 v1 _s0

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h234 hm arg)
  exact h203 hm v0 _s0 v1

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50] := by
  intro v0 v1
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h206 hm v0 _s0 v1

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-51] := by
  intro v0 v1
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h207 hm v0 _s0 v1

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-49] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h214 hm _s0 v0 v1

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-50] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h215 hm _s0 v0 v1

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5] := by
  intro v0 v1
  have _s0 : p 20 := Classical.byContradiction (fun arg => h236 hm arg)
  exact h218 hm v0 v1 _s0

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h234 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-53] := by
  intro v0 v1
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h224 hm v0 _s0 v1

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-52] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h227 hm _s0 v0 v1

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h234 hm arg)
  have _s1 : p 20 := Classical.byContradiction (fun arg => h236 hm arg)
  exact h230 hm v0 _s0 _s1

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 45 := fun arg => h286 hm arg
  have _s1 : ¬p 46 := fun arg => h287 hm arg
  have _s2 : p 18 := Classical.byContradiction (fun arg => h220 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h298 hm arg v0
  have _s4 : ¬p 2 := fun arg => h168 hm _s0 arg _s2
  have _s5 : ¬p 23 := fun arg => h19 hm arg _s4
  have _s6 : ¬p 48 := fun arg => h195 hm arg _s4
  have _s7 : p 24 := Classical.byContradiction (fun arg => h239 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h22 hm _s7 arg)
  have _s9 : ¬p 16 := fun arg => h171 hm _s1 _s8 arg
  have _s10 : p 49 := Classical.byContradiction (fun arg => h200 hm arg _s8 _s2)
  have _s11 : ¬p 50 := fun arg => h202 hm arg _s9
  exact h208 hm _s10 _s3 _s6 _s11

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 52 := fun arg => h301 hm arg
  exact h297 hm _s0 v0

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h302 hm arg
  exact h12 hm v0 _s0

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h302 hm arg
  exact h132 hm v0 _s0

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h302 hm arg
  exact h199 hm v0 _s0

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 52 := fun arg => h301 hm arg
  have _s1 : ¬p 34 := fun arg => h261 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h216 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h222 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h75 hm _s1 _s2 arg
  have _s5 : ¬p 24 := fun arg => h23 hm arg _s3
  have _s6 : ¬p 27 := fun arg => h35 hm arg _s4
  have _s7 : p 23 := Classical.byContradiction (fun arg => h239 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h19 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h20 hm _s7 arg
  have _s10 : p 28 := Classical.byContradiction (fun arg => h242 hm arg _s8)
  exact h43 hm _s10 _s9 _s6

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 51 := fun arg => h306 hm arg
  exact h296 hm _s0 v0

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h307 hm arg
  exact h3 hm v0 _s0

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h307 hm arg
  exact h22 hm v0 _s0

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h307 hm arg
  exact h52 hm v0 _s0

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h307 hm arg
  exact h105 hm v0 _s0

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h309 hm arg
  exact h239 hm v0 _s0

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h312 hm arg)
  exact h19 hm _s0 v0

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h312 hm arg)
  exact h20 hm _s0 v0

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h313 hm arg)
  exact h242 hm v0 _s0

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h313 hm arg)
  have _s1 : ¬p 33 := fun arg => h260 hm arg
  exact h72 hm _s1 _s0 v0

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h313 hm arg)
  exact h290 hm v0 _s0

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h315 hm arg)
  exact h243 hm v0 _s0

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h315 hm arg)
  have _s1 : ¬p 3 := fun arg => h314 hm arg
  exact h43 hm _s0 _s1 v0

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h316 hm arg
  exact h9 hm v0 _s0

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h316 hm arg
  exact h47 hm v0 _s0

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h316 hm arg
  exact h141 hm v0 _s0

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h317 hm arg)
  exact h294 hm v0 _s0

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h317 hm arg)
  have _s1 : ¬p 49 := fun arg => h305 hm arg
  have _s2 : ¬p 3 := fun arg => h314 hm arg
  exact h204 hm _s0 _s2 _s1 v0

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h318 hm arg
  have _s1 : ¬p 29 := fun arg => h321 hm arg
  have _s2 : ¬p 31 := fun arg => h310 hm arg
  exact h60 hm v0 _s0 _s1 _s2

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h319 hm arg)
  exact h35 hm _s0 v0

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 43 := fun arg => h322 hm arg
  have _s1 : ¬p 40 := fun arg => h304 hm arg
  have _s2 : ¬p 3 := fun arg => h314 hm arg
  exact h279 hm v0 _s2 _s1 _s0

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 50 := Classical.byContradiction (fun arg => h324 hm arg)
  exact h202 hm _s0 v0

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 30 := fun arg => h325 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h326 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h313 hm arg)
  exact h51 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h329 hm)

theorem decoded : (numeric data).relabel (decode 3 6) = specification 3 6 [] := by rfl

theorem covered : (specification 3 6 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 6) unsat

#print axioms covered

end Green28R06.Pair03x06

