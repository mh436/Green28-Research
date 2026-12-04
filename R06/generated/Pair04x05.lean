import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x05

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [2],
   [10],
   [-12,11],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [-22,21],
   [12],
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
   [-27,9],
   [-27,-10],
   [27,-9,10],
   [23,24,25,26,27],
   [-28,1],
   [-28,11],
   [28,-1,-11],
   [-28,2],
   [-28,12],
   [-29,1],
   [-29,13],
   [29,-1,-13],
   [-30,3],
   [-30,11],
   [30,-3,-11],
   [-29,2,30],
   [-29,14,30],
   [-2,-14,-30],
   [-30,4,29],
   [-30,12,29],
   [-4,-12,-29]]

private def chunk2 : List (List Int) :=
  [[-31,1],
   [-31,15],
   [31,-1,-15],
   [-32,3],
   [-32,13],
   [32,-3,-13],
   [-33,5],
   [-33,11],
   [33,-5,-11],
   [-31,2,32,33],
   [-31,16,32,33],
   [-2,-16,-32],
   [-2,-16,-33],
   [-32,4,31,33],
   [-32,14,31,33],
   [-4,-14,-31],
   [-4,-14,-33],
   [-33,6,31,32],
   [-33,12,31,32],
   [-6,-12,-31],
   [-6,-12,-32],
   [-34,1],
   [-34,17],
   [34,-1,-17]]

private def chunk3 : List (List Int) :=
  [[-35,3],
   [-35,15],
   [35,-3,-15],
   [-36,5],
   [-36,13],
   [36,-5,-13],
   [-37,7],
   [-37,11],
   [37,-7,-11],
   [-34,2,35,36,37],
   [-34,18,35,36,37],
   [-2,-18,-35],
   [-2,-18,-36],
   [-2,-18,-37],
   [-35,4,34,36,37],
   [-35,16,34,36,37],
   [-4,-16,-34],
   [-4,-16,-36],
   [-4,-16,-37],
   [-36,6,34,35,37],
   [-36,14,34,35,37],
   [-6,-14,-34],
   [-6,-14,-35],
   [-6,-14,-37]]

private def chunk4 : List (List Int) :=
  [[-37,8,34,35,36],
   [-37,12,34,35,36],
   [-8,-12,-34],
   [-8,-12,-35],
   [-8,-12,-36],
   [-38,1],
   [-38,19],
   [38,-1,-19],
   [-39,3],
   [-39,17],
   [39,-3,-17],
   [-40,5],
   [-40,15],
   [40,-5,-15],
   [-41,7],
   [-41,13],
   [41,-7,-13],
   [-42,9],
   [-42,11],
   [42,-9,-11],
   [-38,2,39,40,41,42],
   [-38,20,39,40,41,42],
   [-2,-20,-39],
   [-2,-20,-40]]

private def chunk5 : List (List Int) :=
  [[-2,-20,-41],
   [-2,-20,-42],
   [-39,4,38,40,41,42],
   [-39,18,38,40,41,42],
   [-4,-18,-38],
   [-4,-18,-40],
   [-4,-18,-41],
   [-4,-18,-42],
   [-40,6,38,39,41,42],
   [-40,16,38,39,41,42],
   [-6,-16,-38],
   [-6,-16,-39],
   [-6,-16,-41],
   [-6,-16,-42],
   [-41,8,38,39,40,42],
   [-41,14,38,39,40,42],
   [-8,-14,-38],
   [-8,-14,-39],
   [-8,-14,-40],
   [-8,-14,-42],
   [-42,10,38,39,40,41],
   [-42,12,38,39,40,41],
   [-10,-12,-38],
   [-10,-12,-39]]

private def chunk6 : List (List Int) :=
  [[-10,-12,-40],
   [-10,-12,-41],
   [-43,1],
   [-43,21],
   [43,-1,-21],
   [-44,3],
   [-44,19],
   [44,-3,-19],
   [-45,5],
   [-45,17],
   [45,-5,-17],
   [-46,7],
   [-46,15],
   [46,-7,-15],
   [-47,9],
   [-47,13],
   [47,-9,-13],
   [-43,2,44,45,46,47],
   [-43,22,44,45,46,47],
   [-2,-22,-44],
   [-2,-22,-45],
   [-2,-22,-46],
   [-2,-22,-47],
   [-44,4,43,45,46,47]]

private def chunk7 : List (List Int) :=
  [[-44,20,43,45,46,47],
   [-4,-20,-43],
   [-4,-20,-45],
   [-4,-20,-46],
   [-4,-20,-47],
   [-45,6,43,44,46,47],
   [-45,18,43,44,46,47],
   [-6,-18,-43],
   [-6,-18,-44],
   [-6,-18,-46],
   [-6,-18,-47],
   [-46,8,43,44,45,47],
   [-46,16,43,44,45,47],
   [-8,-16,-43],
   [-8,-16,-44],
   [-8,-16,-45],
   [-8,-16,-47],
   [-47,10,43,44,45,46],
   [-47,14,43,44,45,46],
   [-10,-14,-43],
   [-10,-14,-44],
   [-10,-14,-45],
   [-10,-14,-46],
   [-48,3]]

private def chunk8 : List (List Int) :=
  [[-48,21],
   [48,-3,-21],
   [-49,5],
   [-49,19],
   [49,-5,-19],
   [-50,7],
   [-50,17],
   [50,-7,-17],
   [-51,9],
   [-51,15],
   [51,-9,-15],
   [-48,4,49,50,51],
   [-48,22,49,50,51],
   [-4,-22,-49],
   [-4,-22,-50],
   [-4,-22,-51],
   [-49,6,48,50,51],
   [-49,20,48,50,51],
   [-6,-20,-48],
   [-6,-20,-50],
   [-6,-20,-51],
   [-50,8,48,49,51],
   [-50,18,48,49,51],
   [-8,-18,-48]]

private def chunk9 : List (List Int) :=
  [[-8,-18,-49],
   [-8,-18,-51],
   [-51,10,48,49,50],
   [-51,16,48,49,50],
   [-10,-16,-48],
   [-10,-16,-49],
   [-10,-16,-50],
   [-52,5],
   [-52,21],
   [52,-5,-21],
   [-53,7],
   [-53,19],
   [53,-7,-19],
   [-54,9],
   [-54,17],
   [54,-9,-17],
   [-52,6,53,54],
   [-52,22,53,54],
   [-6,-22,-53],
   [-6,-22,-54],
   [-53,8,52,54],
   [-53,20,52,54],
   [-8,-20,-52],
   [-8,-20,-54]]

private def chunk10 : List (List Int) :=
  [[-54,10,52,53],
   [-54,18,52,53],
   [-10,-18,-52],
   [-10,-18,-53],
   [-55,7],
   [-55,21],
   [55,-7,-21],
   [-56,9],
   [-56,19],
   [56,-9,-19],
   [-55,8,56],
   [-55,22,56],
   [-8,-22,-56],
   [-56,10,55],
   [-56,20,55],
   [-10,-20,-55],
   [-57,9],
   [-57,21],
   [57,-9,-21],
   [-57,10],
   [-57,22]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,-2] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,3] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-4] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,5] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-6] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,7] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-8] := hm 1 1 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-10] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,24,25,26,27] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-1,-11] := hm 1 9 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,13] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-1,-13] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-3,-11] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-30] := hm 1 20 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,4,29] := hm 1 21 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-29] := hm 1 23 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,15] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-1,-15] := hm 2 2 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,13] := hm 2 4 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-5,-11] := hm 2 8 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-32] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-33] := hm 2 12 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,6,31,32] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-31] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-32] := hm 2 20 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-1,-17] := hm 2 23 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,15] := hm 3 1 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,13] := hm 3 4 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,7] := hm 3 6 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-7,-11] := hm 3 8 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-35] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-36] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-37] := hm 3 13 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-34] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-35] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-36] := hm 4 4 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-19] := hm 4 7 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-5,-15] := hm 4 13 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-9,-11] := hm 4 19 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-39] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-40] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-41] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-42] := hm 5 1 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-42] := hm 5 7 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-42] := hm 5 13 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-42] := hm 5 19 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-38] := hm 5 22 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-39] := hm 5 23 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-40] := hm 6 0 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-41] := hm 6 1 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-21] := hm 6 4 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,19] := hm 6 6 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-5,-17] := hm 6 10 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-7,-15] := hm 6 13 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-9,-13] := hm 6 16 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-45] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-46] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-47] := hm 6 22 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-43] := hm 7 7 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-43] := hm 7 13 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-21] := hm 8 1 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,19] := hm 8 3 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,7] := hm 8 5 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,15] := hm 8 9 _ rfl

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-9,-15] := hm 8 10 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,49,50,51] := hm 8 11 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-50] := hm 8 14 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-51] := hm 8 15 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,8,48,49,51] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,18,48,49,51] := hm 8 22 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,16,48,49,50] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-48] := hm 9 4 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-50] := hm 9 6 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5,-21] := hm 9 9 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,19] := hm 9 11 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-9,-17] := hm 9 15 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,6,53,54] := hm 9 16 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-22,-54] := hm 9 19 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,18,52,53] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-52] := hm 10 2 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,7] := hm 10 4 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7,-21] := hm 10 6 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,19] := hm 10 8 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,8,56] := hm 10 10 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-9,-21] := hm 10 18 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h8 hm _s0 v0

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h13 hm _s0 v0

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h17 hm v0 _s0

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h29 hm v0 _s0

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,25,26] := by
  intro v0 v1 v2
  have _s0 : ¬p 22 := fun arg => h266 hm arg
  have _s1 : ¬p 26 := fun arg => h267 hm arg
  exact h31 hm _s0 v0 v1 v2 _s1

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h262 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h264 hm arg)
  exact h34 hm v0 _s0 _s1

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h262 hm arg)
  exact h39 hm v0 _s0 v1

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h264 hm arg)
  exact h42 hm v0 v1 _s0

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h45 hm _s0 v0 v1

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-29] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h48 hm v0 _s0 v1

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h262 hm arg)
  exact h51 hm v0 _s0 v1

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h264 hm arg)
  exact h57 hm v0 v1 _s0

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-32] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h60 hm _s0 v0 v1

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-33] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h61 hm _s0 v0 v1

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-31] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h69 hm v0 _s0 v1

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h262 hm arg)
  exact h72 hm v0 _s0 v1

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h264 hm arg)
  exact h81 hm v0 v1 _s0

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-35] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h84 hm _s0 v0 v1

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-36] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h85 hm _s0 v0 v1

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h86 hm _s0 v0 v1

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h99 hm v0 _s0 v1

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-35] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h100 hm v0 _s0 v1

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h101 hm v0 _s0 v1

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h262 hm arg)
  exact h104 hm v0 _s0 v1

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h263 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h264 hm arg)
  exact h116 hm v0 _s0 _s1

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h119 hm _s0 v0 v1

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h120 hm _s0 v0 v1

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h121 hm _s0 v0 v1

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h289 hm arg)
  exact h122 hm _s0 v0 _s1

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h289 hm arg)
  exact h128 hm v0 v1 _s0

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h289 hm arg)
  exact h134 hm v0 v1 _s0

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h289 hm arg)
  exact h140 hm v0 v1 _s0

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h143 hm _s0 _s1 v0

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 37 := fun arg => h297 hm arg
  exact h288 hm _s0 v0

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h144 hm _s0 _s1 v0

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h145 hm _s0 _s1 v0

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h146 hm _s0 _s1 v0

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h262 hm arg)
  have _s1 : p 20 := Classical.byContradiction (fun arg => h265 hm arg)
  exact h149 hm v0 _s0 _s1

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h298 hm arg
  exact h151 hm v0 _s0

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h263 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h165 hm _s0 _s1 v0

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h166 hm _s0 _s1 v0

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h167 hm _s0 _s1 v0

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h307 hm arg
  exact h304 hm _s0 v0

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h308 hm arg
  exact h9 hm v0 _s0

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h308 hm arg
  exact h38 hm v0 _s0

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h308 hm arg
  exact h53 hm v0 _s0

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h308 hm arg
  exact h77 hm v0 _s0

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h302 hm arg)
  exact h176 hm v0 v1 _s0

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h302 hm arg)
  exact h182 hm v0 v1 _s0

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3] := by
  intro v0 v1
  have _s0 : p 20 := Classical.byContradiction (fun arg => h265 hm arg)
  exact h194 hm v0 v1 _s0

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h298 hm arg
  exact h196 hm v0 _s0

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h263 hm arg)
  exact h203 hm v0 _s0 v1

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,50,51] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 48 := fun arg => h316 hm arg
  exact h204 hm v0 v1 _s0 v2 v3

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50] := by
  intro v0 v1
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h207 hm v0 _s0 v1

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-51] := by
  intro v0 v1
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h208 hm v0 _s0 v1

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,8,48,51] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 48 := fun arg => h316 hm arg
  exact h214 hm v0 v1 v2 _s0 v3

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,18,48,51] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 48 := fun arg => h316 hm arg
  exact h215 hm v0 v1 v2 _s0 v3

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,16,48,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 48 := fun arg => h316 hm arg
  exact h220 hm v0 v1 v2 _s0 v3

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-48] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h221 hm _s0 v0 v1

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-50] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h223 hm _s0 v0 v1

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5] := by
  intro v0 v1
  have _s0 : p 20 := Classical.byContradiction (fun arg => h265 hm arg)
  exact h226 hm v0 v1 _s0

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h298 hm arg
  exact h228 hm v0 _s0

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h263 hm arg)
  exact h232 hm v0 _s0 v1

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,6,54] := by
  intro v0 v1 v2
  have _s0 : ¬p 52 := fun arg => h327 hm arg
  exact h233 hm v0 v1 _s0 v2

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-54] := by
  intro v0 v1
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h236 hm v0 _s0 v1

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,18,52] := by
  intro v0 v1 v2
  have _s0 : ¬p 52 := fun arg => h327 hm arg
  exact h242 hm v0 v1 v2 _s0

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-52] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7] := by
  intro v0 v1
  have _s0 : p 20 := Classical.byContradiction (fun arg => h265 hm arg)
  exact h247 hm v0 v1 _s0

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h298 hm arg
  exact h249 hm v0 _s0

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,8] := by
  intro v0 v1
  have _s0 : ¬p 55 := fun arg => h334 hm arg
  exact h251 hm v0 v1 _s0

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h263 hm arg)
  have _s1 : p 20 := Classical.byContradiction (fun arg => h265 hm arg)
  exact h259 hm v0 _s0 _s1

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h310 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h19 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h20 hm v0 arg
  have _s3 : p 29 := Classical.byContradiction (fun arg => h271 hm arg _s1)
  exact h46 hm _s3 _s2 _s0

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 45 := fun arg => h306 hm arg
  have _s1 : ¬p 23 := fun arg => h337 hm arg
  have _s2 : ¬p 31 := fun arg => h311 hm arg
  have _s3 : p 6 := Classical.byContradiction (fun arg => h245 hm v0 arg)
  have _s4 : p 7 := Classical.byContradiction (fun arg => h335 hm v0 arg)
  have _s5 : ¬p 14 := fun arg => h158 hm _s0 _s3 arg
  have _s6 : ¬p 25 := fun arg => h26 hm arg _s4
  have _s7 : ¬p 30 := fun arg => h50 hm arg _s5
  have _s8 : p 24 := Classical.byContradiction (fun arg => h268 hm _s1 arg _s6)
  have _s9 : p 4 := Classical.byContradiction (fun arg => h22 hm _s8 arg)
  have _s10 : ¬p 5 := fun arg => h23 hm _s8 arg
  have _s11 : p 32 := Classical.byContradiction (fun arg => h275 hm arg _s9)
  exact h66 hm _s11 _s10 _s7 _s2

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 54 := fun arg => h338 hm arg
  exact h333 hm _s0 v0

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h339 hm arg
  exact h4 hm v0 _s0

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h339 hm arg
  exact h25 hm v0 _s0

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h339 hm arg
  exact h79 hm v0 _s0

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h339 hm arg
  exact h198 hm v0 _s0

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : ¬p 25 := fun arg => h341 hm arg
  have _s1 : ¬p 23 := fun arg => h337 hm arg
  exact h268 hm _s1 v0 _s0

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h344 hm arg)
  exact h22 hm _s0 v0

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h344 hm arg)
  exact h23 hm _s0 v0

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h345 hm arg)
  exact h275 hm v0 _s0

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h345 hm arg)
  have _s1 : ¬p 39 := fun arg => h300 hm arg
  exact h110 hm _s1 _s0 v0

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h345 hm arg)
  have _s1 : ¬p 44 := fun arg => h305 hm arg
  exact h155 hm _s1 _s0 v0

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h345 hm arg)
  exact h326 hm v0 _s0

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h347 hm arg)
  exact h277 hm v0 _s0

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h347 hm arg)
  have _s1 : ¬p 5 := fun arg => h346 hm arg
  have _s2 : ¬p 31 := fun arg => h311 hm arg
  exact h66 hm _s0 _s1 v0 _s2

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h348 hm arg
  exact h74 hm v0 _s0

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h348 hm arg
  exact h202 hm v0 _s0

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 30 := Classical.byContradiction (fun arg => h352 hm arg)
  have _s1 : ¬p 14 := fun arg => h348 hm arg
  exact h50 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h355 hm)

theorem decoded : (numeric data).relabel (decode 4 5) = specification 4 5 [] := by rfl

theorem covered : (specification 4 5 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 5) unsat

#print axioms covered

end Green28R06.Pair04x05

