import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x05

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
   [10],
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
   [-24,7]]

private def chunk1 : List (List Int) :=
  [[-24,-8],
   [24,-7,8],
   [21,22,23,24],
   [-25,1],
   [-25,9],
   [25,-1,-9],
   [-25,2],
   [-25,10],
   [-26,1],
   [-26,11],
   [26,-1,-11],
   [-27,3],
   [-27,9],
   [27,-3,-9],
   [-26,2,27],
   [-26,12,27],
   [-2,-12,-27],
   [-27,4,26],
   [-27,10,26],
   [-4,-10,-26],
   [-28,1],
   [-28,13],
   [28,-1,-13],
   [-29,3]]

private def chunk2 : List (List Int) :=
  [[-29,11],
   [29,-3,-11],
   [-30,5],
   [-30,9],
   [30,-5,-9],
   [-28,2,29,30],
   [-28,14,29,30],
   [-2,-14,-29],
   [-2,-14,-30],
   [-29,4,28,30],
   [-29,12,28,30],
   [-4,-12,-28],
   [-4,-12,-30],
   [-30,6,28,29],
   [-30,10,28,29],
   [-6,-10,-28],
   [-6,-10,-29],
   [-31,1],
   [-31,15],
   [31,-1,-15],
   [-32,3],
   [-32,13],
   [32,-3,-13],
   [-33,5]]

private def chunk3 : List (List Int) :=
  [[-33,11],
   [33,-5,-11],
   [-34,7],
   [-34,9],
   [34,-7,-9],
   [-31,2,32,33,34],
   [-31,16,32,33,34],
   [-2,-16,-32],
   [-2,-16,-33],
   [-2,-16,-34],
   [-32,4,31,33,34],
   [-32,14,31,33,34],
   [-4,-14,-31],
   [-4,-14,-33],
   [-4,-14,-34],
   [-33,6,31,32,34],
   [-33,12,31,32,34],
   [-6,-12,-31],
   [-6,-12,-32],
   [-6,-12,-34],
   [-34,8,31,32,33],
   [-34,10,31,32,33],
   [-8,-10,-31],
   [-8,-10,-32]]

private def chunk4 : List (List Int) :=
  [[-8,-10,-33],
   [-35,1],
   [-35,17],
   [35,-1,-17],
   [-36,3],
   [-36,15],
   [36,-3,-15],
   [-37,5],
   [-37,13],
   [37,-5,-13],
   [-38,7],
   [-38,11],
   [38,-7,-11],
   [-35,2,36,37,38],
   [-35,18,36,37,38],
   [-2,-18,-36],
   [-2,-18,-37],
   [-2,-18,-38],
   [-36,4,35,37,38],
   [-36,16,35,37,38],
   [-4,-16,-35],
   [-4,-16,-37],
   [-4,-16,-38],
   [-37,6,35,36,38]]

private def chunk5 : List (List Int) :=
  [[-37,14,35,36,38],
   [-6,-14,-35],
   [-6,-14,-36],
   [-6,-14,-38],
   [-38,8,35,36,37],
   [-38,12,35,36,37],
   [-8,-12,-35],
   [-8,-12,-36],
   [-8,-12,-37],
   [-39,1],
   [-39,19],
   [39,-1,-19],
   [-40,3],
   [-40,17],
   [40,-3,-17],
   [-41,5],
   [-41,15],
   [41,-5,-15],
   [-42,7],
   [-42,13],
   [42,-7,-13],
   [-39,2,40,41,42],
   [-39,20,40,41,42],
   [-2,-20,-40]]

private def chunk6 : List (List Int) :=
  [[-2,-20,-41],
   [-2,-20,-42],
   [-40,4,39,41,42],
   [-40,18,39,41,42],
   [-4,-18,-39],
   [-4,-18,-41],
   [-4,-18,-42],
   [-41,6,39,40,42],
   [-41,16,39,40,42],
   [-6,-16,-39],
   [-6,-16,-40],
   [-6,-16,-42],
   [-42,8,39,40,41],
   [-42,14,39,40,41],
   [-8,-14,-39],
   [-8,-14,-40],
   [-8,-14,-41],
   [-43,3],
   [-43,19],
   [43,-3,-19],
   [-44,5],
   [-44,17],
   [44,-5,-17],
   [-45,7]]

private def chunk7 : List (List Int) :=
  [[-45,15],
   [45,-7,-15],
   [-43,4,44,45],
   [-43,20,44,45],
   [-4,-20,-44],
   [-4,-20,-45],
   [-44,6,43,45],
   [-44,18,43,45],
   [-6,-18,-43],
   [-6,-18,-45],
   [-45,8,43,44],
   [-45,16,43,44],
   [-8,-16,-43],
   [-8,-16,-44],
   [-46,5],
   [-46,19],
   [46,-5,-19],
   [-47,7],
   [-47,17],
   [47,-7,-17],
   [-46,6,47],
   [-46,20,47],
   [-6,-20,-47],
   [-47,8,46]]

private def chunk8 : List (List Int) :=
  [[-47,18,46],
   [-8,-18,-46],
   [-48,7],
   [-48,19],
   [48,-7,-19],
   [-48,8],
   [-48,20]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := hm 0 13 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,-2] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,3] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-4] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,5] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,-6] := hm 0 21 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-8] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,22,23,24] := hm 1 2 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,-1,-9] := hm 1 5 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-1,-11] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-3,-9] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-27] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-26] := hm 1 19 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,13] := hm 1 21 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-1,-13] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,3] := hm 1 23 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-5,-9] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-29] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-30] := hm 2 8 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,6,28,29] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-28] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-29] := hm 2 16 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-1,-15] := hm 2 19 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-5,-11] := hm 3 1 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-7,-9] := hm 3 4 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-32] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-33] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-34] := hm 3 9 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-34] := hm 3 14 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-34] := hm 3 19 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-31] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-32] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-33] := hm 4 0 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,17] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-1,-17] := hm 4 3 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,15] := hm 4 5 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,13] := hm 4 8 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-7,-11] := hm 4 12 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,18,36,37,38] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-37] := hm 4 16 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-38] := hm 4 17 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,6,35,36,38] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,14,35,36,38] := hm 5 0 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,12,35,36,37] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-35] := hm 5 6 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-37] := hm 5 8 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-19] := hm 5 11 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3,-17] := hm 5 14 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,15] := hm 5 16 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-7,-13] := hm 5 20 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-40] := hm 5 23 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-42] := hm 6 1 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-39] := hm 6 4 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3,-19] := hm 6 19 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,17] := hm 6 21 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,15] := hm 7 0 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,4,44,45] := hm 7 2 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-20,-44] := hm 7 4 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,6,43,45] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,18,43,45] := hm 7 7 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5,-19] := hm 7 16 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,17] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-7,-17] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,6,47] := hm 7 20 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-47] := hm 7 22 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-46] := hm 8 1 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-7,-19] := hm 8 4 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h7 hm _s0 v0

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h12 hm _s0 v0

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h16 hm v0 _s0

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h25 hm v0 _s0

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22,23] := by
  intro v0 v1
  have _s0 : ¬p 20 := fun arg => h204 hm arg
  have _s1 : ¬p 23 := fun arg => h205 hm arg
  exact h27 hm _s0 v0 v1 _s1

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h200 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h202 hm arg)
  exact h30 hm v0 _s0 _s1

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h200 hm arg)
  exact h35 hm v0 _s0 v1

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h202 hm arg)
  exact h38 hm v0 v1 _s0

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-27] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h41 hm _s0 v0 v1

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h44 hm v0 _s0 v1

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h200 hm arg)
  exact h47 hm v0 _s0 v1

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h202 hm arg)
  exact h53 hm v0 v1 _s0

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-29] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h56 hm _s0 v0 v1

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h57 hm _s0 v0 v1

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h64 hm v0 _s0 v1

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-29] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h65 hm v0 _s0 v1

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h200 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h201 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h202 hm arg)
  exact h77 hm v0 _s0 _s1

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-32] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h80 hm _s0 v0 v1

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-33] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h81 hm _s0 v0 v1

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h219 hm arg)
  exact h82 hm _s0 v0 _s1

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h219 hm arg)
  exact h87 hm v0 v1 _s0

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h219 hm arg)
  exact h92 hm v0 v1 _s0

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h95 hm _s0 _s1 v0

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h225 hm arg
  exact h218 hm _s0 v0

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h96 hm _s0 _s1 v0

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h97 hm _s0 _s1 v0

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h200 hm arg)
  exact h100 hm v0 _s0 v1

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h226 hm arg
  exact h102 hm v0 _s0

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h201 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,18,37,38] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 35 := fun arg => h230 hm arg
  exact h111 hm v0 v1 _s0 v2 v3

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h113 hm _s0 v0 v1

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h114 hm _s0 v0 v1

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,6,35,38] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 35 := fun arg => h230 hm arg
  exact h120 hm v0 v1 v2 _s0 v3

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,14,35,38] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 35 := fun arg => h230 hm arg
  exact h121 hm v0 v1 v2 _s0 v3

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,12,35,37] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 35 := fun arg => h230 hm arg
  exact h126 hm v0 v1 v2 _s0 v3

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-35] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-37] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h200 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h203 hm arg)
  exact h132 hm v0 _s0 _s1

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h226 hm arg
  exact h137 hm v0 _s0

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h201 hm arg)
  exact h141 hm v0 _s0 v1

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h144 hm _s0 _s1 v0

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h146 hm _s0 _s1 v0

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : ¬p 41 := fun arg => h244 hm arg
  exact h242 hm _s0 v0

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h245 hm arg
  exact h9 hm v0 _s0

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h245 hm arg
  exact h46 hm v0 _s0

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h245 hm arg
  exact h105 hm v0 _s0

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h240 hm arg)
  exact h149 hm v0 v1 _s0

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h203 hm arg)
  exact h164 hm v0 v1 _s0

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h226 hm arg
  exact h169 hm v0 _s0

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,4,44] := by
  intro v0 v1 v2
  have _s0 : ¬p 44 := fun arg => h251 hm arg
  exact h171 hm v0 v1 v2 _s0

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h173 hm v0 _s0 v1

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,6,43] := by
  intro v0 v1 v2
  have _s0 : ¬p 44 := fun arg => h251 hm arg
  exact h175 hm v0 v1 v2 _s0

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,18,43] := by
  intro v0 v1 v2
  have _s0 : ¬p 44 := fun arg => h251 hm arg
  exact h176 hm v0 v1 v2 _s0

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h203 hm arg)
  exact h185 hm v0 v1 _s0

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h201 hm arg)
  exact h188 hm v0 _s0 v1

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-47] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h191 hm v0 _s0 v1

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-46] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h194 hm _s0 v0 v1

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h201 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h203 hm arg)
  exact h197 hm v0 _s0 _s1

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 39 := fun arg => h243 hm arg
  have _s1 : ¬p 27 := fun arg => h247 hm arg
  have _s2 : p 16 := Classical.byContradiction (fun arg => h187 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h258 hm arg v0
  have _s4 : ¬p 2 := fun arg => h135 hm _s0 arg _s2
  have _s5 : ¬p 21 := fun arg => h18 hm arg _s4
  have _s6 : ¬p 28 := fun arg => h48 hm arg _s4
  have _s7 : p 22 := Classical.byContradiction (fun arg => h206 hm _s5 arg)
  have _s8 : ¬p 29 := fun arg => h62 hm arg _s3 _s1 _s6
  have _s9 : p 4 := Classical.byContradiction (fun arg => h21 hm _s7 arg)
  exact h213 hm _s8 _s9

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h261 hm arg
  exact h257 hm _s0 v0

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h262 hm arg
  exact h11 hm v0 _s0

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h262 hm arg
  exact h99 hm v0 _s0

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h262 hm arg
  exact h166 hm v0 _s0

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 43 := fun arg => h265 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h18 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h19 hm v0 arg
  have _s3 : p 42 := Classical.byContradiction (fun arg => h250 hm arg _s1)
  exact h252 hm _s3 _s2 _s0

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : ¬p 21 := fun arg => h266 hm arg
  exact h206 hm _s0 v0

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 22 := Classical.byContradiction (fun arg => h267 hm arg)
  exact h21 hm _s0 v0

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 22 := Classical.byContradiction (fun arg => h267 hm arg)
  exact h22 hm _s0 v0

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h268 hm arg)
  exact h213 hm v0 _s0

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h268 hm arg)
  have _s1 : ¬p 32 := fun arg => h228 hm arg
  exact h74 hm _s1 _s0 v0

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h268 hm arg)
  exact h256 hm v0 _s0

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 45 := Classical.byContradiction (fun arg => h272 hm arg)
  have _s1 : ¬p 5 := fun arg => h269 hm arg
  have _s2 : ¬p 46 := fun arg => h261 hm arg
  exact h189 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h273 hm)

theorem decoded : (numeric data).relabel (decode 3 5) = specification 3 5 [] := by rfl

theorem covered : (specification 3 5 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 5) unsat

#print axioms covered

end Green28R06.Pair03x05

