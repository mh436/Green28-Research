import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x04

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
   [10],
   [18],
   [-19,1],
   [-19,-2],
   [19,-1,2],
   [-20,3],
   [-20,-4],
   [20,-3,4],
   [-21,5],
   [-21,-6],
   [21,-5,6],
   [-22,7],
   [-22,-8]]

private def chunk1 : List (List Int) :=
  [[22,-7,8],
   [19,20,21,22],
   [-23,1],
   [-23,9],
   [23,-1,-9],
   [-23,2],
   [-23,10],
   [-24,1],
   [-24,11],
   [24,-1,-11],
   [-25,3],
   [-25,9],
   [25,-3,-9],
   [-24,2,25],
   [-24,12,25],
   [-2,-12,-25],
   [-25,4,24],
   [-25,10,24],
   [-4,-10,-24],
   [-26,1],
   [-26,13],
   [26,-1,-13],
   [-27,3],
   [-27,11]]

private def chunk2 : List (List Int) :=
  [[27,-3,-11],
   [-28,5],
   [-28,9],
   [28,-5,-9],
   [-26,2,27,28],
   [-26,14,27,28],
   [-2,-14,-27],
   [-2,-14,-28],
   [-27,4,26,28],
   [-27,12,26,28],
   [-4,-12,-26],
   [-4,-12,-28],
   [-28,6,26,27],
   [-28,10,26,27],
   [-6,-10,-26],
   [-6,-10,-27],
   [-29,1],
   [-29,15],
   [29,-1,-15],
   [-30,3],
   [-30,13],
   [30,-3,-13],
   [-31,5],
   [-31,11]]

private def chunk3 : List (List Int) :=
  [[31,-5,-11],
   [-32,7],
   [-32,9],
   [32,-7,-9],
   [-29,2,30,31,32],
   [-29,16,30,31,32],
   [-2,-16,-30],
   [-2,-16,-31],
   [-2,-16,-32],
   [-30,4,29,31,32],
   [-30,14,29,31,32],
   [-4,-14,-29],
   [-4,-14,-31],
   [-4,-14,-32],
   [-31,6,29,30,32],
   [-31,12,29,30,32],
   [-6,-12,-29],
   [-6,-12,-30],
   [-6,-12,-32],
   [-32,8,29,30,31],
   [-32,10,29,30,31],
   [-8,-10,-29],
   [-8,-10,-30],
   [-8,-10,-31]]

private def chunk4 : List (List Int) :=
  [[-33,1],
   [-33,17],
   [33,-1,-17],
   [-34,3],
   [-34,15],
   [34,-3,-15],
   [-35,5],
   [-35,13],
   [35,-5,-13],
   [-36,7],
   [-36,11],
   [36,-7,-11],
   [-33,2,34,35,36],
   [-33,18,34,35,36],
   [-2,-18,-34],
   [-2,-18,-35],
   [-2,-18,-36],
   [-34,4,33,35,36],
   [-34,16,33,35,36],
   [-4,-16,-33],
   [-4,-16,-35],
   [-4,-16,-36],
   [-35,6,33,34,36],
   [-35,14,33,34,36]]

private def chunk5 : List (List Int) :=
  [[-6,-14,-33],
   [-6,-14,-34],
   [-6,-14,-36],
   [-36,8,33,34,35],
   [-36,12,33,34,35],
   [-8,-12,-33],
   [-8,-12,-34],
   [-8,-12,-35],
   [-37,3],
   [-37,17],
   [37,-3,-17],
   [-38,5],
   [-38,15],
   [38,-5,-15],
   [-39,7],
   [-39,13],
   [39,-7,-13],
   [-37,4,38,39],
   [-37,18,38,39],
   [-4,-18,-38],
   [-4,-18,-39],
   [-38,6,37,39],
   [-38,16,37,39],
   [-6,-16,-37]]

private def chunk6 : List (List Int) :=
  [[-6,-16,-39],
   [-39,8,37,38],
   [-39,14,37,38],
   [-8,-14,-37],
   [-8,-14,-38],
   [-40,5],
   [-40,17],
   [40,-5,-17],
   [-41,7],
   [-41,15],
   [41,-7,-15],
   [-40,6,41],
   [-40,18,41],
   [-6,-18,-41],
   [-41,8,40],
   [-41,16,40],
   [-8,-16,-40],
   [-42,7],
   [-42,17],
   [42,-7,-17],
   [-42,8],
   [-42,18]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19,-2] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,3] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-4] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,5] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,-6] := hm 0 20 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-8] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19,20,21,22] := hm 1 1 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,-1,-9] := hm 1 4 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,11] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,-1,-11] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,-3,-9] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-25] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,4,24] := hm 1 16 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-24] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-1,-13] := hm 1 21 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,11] := hm 1 23 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-5,-9] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-27] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-28] := hm 2 7 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-26] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-27] := hm 2 15 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-1,-15] := hm 2 18 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-7,-9] := hm 3 3 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-30] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-31] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-32] := hm 3 8 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-32] := hm 3 13 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-32] := hm 3 18 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-29] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-30] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-31] := hm 3 23 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-1,-17] := hm 4 2 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,15] := hm 4 4 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-5,-13] := hm 4 8 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-7,-11] := hm 4 11 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-35] := hm 4 15 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-36] := hm 4 16 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-33] := hm 5 0 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-3,-17] := hm 5 10 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,15] := hm 5 12 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-7,-13] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,4,38,39] := hm 5 17 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-39] := hm 5 20 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,14,37,38] := hm 6 2 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-37] := hm 6 3 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-5,-17] := hm 6 7 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,15] := hm 6 9 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,6,41] := hm 6 11 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-7,-17] := hm 6 19 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h7 hm _s0 v0

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h11 hm _s0 v0

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h15 hm v0 _s0

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h24 hm v0 _s0

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20,21] := by
  intro v0 v1
  have _s0 : ¬p 18 := fun arg => h171 hm arg
  have _s1 : ¬p 21 := fun arg => h172 hm arg
  exact h26 hm _s0 v0 v1 _s1

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h167 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h169 hm arg)
  exact h29 hm v0 _s0 _s1

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h167 hm arg)
  exact h34 hm v0 _s0 v1

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h169 hm arg)
  exact h37 hm v0 v1 _s0

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-25] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h40 hm _s0 v0 v1

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h43 hm v0 _s0 v1

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h167 hm arg)
  exact h46 hm v0 _s0 v1

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h169 hm arg)
  exact h52 hm v0 v1 _s0

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-27] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h55 hm _s0 v0 v1

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-28] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h56 hm _s0 v0 v1

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h63 hm v0 _s0 v1

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-27] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h64 hm v0 _s0 v1

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h167 hm arg)
  exact h67 hm v0 _s0 v1

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h168 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h169 hm arg)
  exact h76 hm v0 _s0 _s1

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h79 hm _s0 v0 v1

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-31] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h80 hm _s0 v0 v1

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h186 hm arg)
  exact h81 hm _s0 v0 _s1

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h186 hm arg)
  exact h86 hm v0 v1 _s0

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h186 hm arg)
  exact h91 hm v0 v1 _s0

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h94 hm _s0 _s1 v0

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h192 hm arg
  exact h185 hm _s0 v0

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h95 hm _s0 _s1 v0

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h96 hm _s0 _s1 v0

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h167 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h170 hm arg)
  exact h99 hm v0 _s0 _s1

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h193 hm arg
  exact h101 hm v0 _s0

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h168 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h112 hm _s0 _s1 v0

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h113 hm _s0 _s1 v0

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 35 := fun arg => h200 hm arg
  exact h198 hm _s0 v0

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h201 hm arg
  exact h8 hm v0 _s0

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h201 hm arg
  exact h33 hm v0 _s0

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h201 hm arg
  exact h48 hm v0 _s0

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h196 hm arg)
  exact h121 hm v0 v1 _s0

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-3] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h170 hm arg)
  exact h131 hm v0 v1 _s0

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h193 hm arg
  exact h133 hm v0 _s0

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h168 hm arg)
  exact h137 hm v0 _s0 v1

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,4,39] := by
  intro v0 v1 v2
  have _s0 : ¬p 37 := fun arg => h207 hm arg
  exact h138 hm v0 v1 _s0 v2

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-39] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h141 hm v0 _s0 v1

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,14,37] := by
  intro v0 v1 v2
  have _s0 : ¬p 37 := fun arg => h207 hm arg
  exact h147 hm v0 v1 v2 _s0

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-37] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h148 hm _s0 v0 v1

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-5] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h170 hm arg)
  exact h152 hm v0 v1 _s0

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h193 hm arg
  exact h154 hm v0 _s0

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,6] := by
  intro v0 v1
  have _s0 : ¬p 40 := fun arg => h214 hm arg
  exact h156 hm v0 v1 _s0

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h168 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h170 hm arg)
  exact h164 hm v0 _s0 _s1

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : ¬p 23 := fun arg => h203 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h17 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h18 hm v0 arg
  have _s3 : p 24 := Classical.byContradiction (fun arg => h176 hm arg _s1)
  exact h41 hm _s3 _s2 _s0

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : ¬p 19 := fun arg => h217 hm arg
  exact h173 hm _s0 v0

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 20 := Classical.byContradiction (fun arg => h218 hm arg)
  exact h20 hm _s0 v0

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 20 := Classical.byContradiction (fun arg => h218 hm arg)
  exact h21 hm _s0 v0

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h219 hm arg)
  exact h180 hm v0 _s0

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h219 hm arg)
  have _s1 : ¬p 34 := fun arg => h199 hm arg
  exact h105 hm _s1 _s0 v0

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h219 hm arg)
  exact h213 hm v0 _s0

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 39 := Classical.byContradiction (fun arg => h223 hm arg)
  have _s1 : ¬p 5 := fun arg => h220 hm arg
  exact h215 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h224 hm)

theorem decoded : (numeric data).relabel (decode 3 4) = specification 3 4 [] := by rfl

theorem covered : (specification 3 4 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 4) unsat

#print axioms covered

end Green28R06.Pair03x04

