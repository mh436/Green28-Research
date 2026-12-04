import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x03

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
   [10],
   [16],
   [-17,1],
   [-17,-2],
   [17,-1,2],
   [-18,3],
   [-18,-4],
   [18,-3,4],
   [-19,5],
   [-19,-6],
   [19,-5,6],
   [-20,7],
   [-20,-8],
   [20,-7,8]]

private def chunk1 : List (List Int) :=
  [[17,18,19,20],
   [-21,1],
   [-21,9],
   [21,-1,-9],
   [-21,2],
   [-21,10],
   [-22,1],
   [-22,11],
   [22,-1,-11],
   [-23,3],
   [-23,9],
   [23,-3,-9],
   [-22,2,23],
   [-22,12,23],
   [-2,-12,-23],
   [-23,4,22],
   [-23,10,22],
   [-4,-10,-22],
   [-24,1],
   [-24,13],
   [24,-1,-13],
   [-25,3],
   [-25,11],
   [25,-3,-11]]

private def chunk2 : List (List Int) :=
  [[-26,5],
   [-26,9],
   [26,-5,-9],
   [-24,2,25,26],
   [-24,14,25,26],
   [-2,-14,-25],
   [-2,-14,-26],
   [-25,4,24,26],
   [-25,12,24,26],
   [-4,-12,-24],
   [-4,-12,-26],
   [-26,6,24,25],
   [-26,10,24,25],
   [-6,-10,-24],
   [-6,-10,-25],
   [-27,1],
   [-27,15],
   [27,-1,-15],
   [-28,3],
   [-28,13],
   [28,-3,-13],
   [-29,5],
   [-29,11],
   [29,-5,-11]]

private def chunk3 : List (List Int) :=
  [[-30,7],
   [-30,9],
   [30,-7,-9],
   [-27,2,28,29,30],
   [-27,16,28,29,30],
   [-2,-16,-28],
   [-2,-16,-29],
   [-2,-16,-30],
   [-28,4,27,29,30],
   [-28,14,27,29,30],
   [-4,-14,-27],
   [-4,-14,-29],
   [-4,-14,-30],
   [-29,6,27,28,30],
   [-29,12,27,28,30],
   [-6,-12,-27],
   [-6,-12,-28],
   [-6,-12,-30],
   [-30,8,27,28,29],
   [-30,10,27,28,29],
   [-8,-10,-27],
   [-8,-10,-28],
   [-8,-10,-29],
   [-31,3]]

private def chunk4 : List (List Int) :=
  [[-31,15],
   [31,-3,-15],
   [-32,5],
   [-32,13],
   [32,-5,-13],
   [-33,7],
   [-33,11],
   [33,-7,-11],
   [-31,4,32,33],
   [-31,16,32,33],
   [-4,-16,-32],
   [-4,-16,-33],
   [-32,6,31,33],
   [-32,14,31,33],
   [-6,-14,-31],
   [-6,-14,-33],
   [-33,8,31,32],
   [-33,12,31,32],
   [-8,-12,-31],
   [-8,-12,-32],
   [-34,5],
   [-34,15],
   [34,-5,-15],
   [-35,7]]

private def chunk5 : List (List Int) :=
  [[-35,13],
   [35,-7,-13],
   [-34,6,35],
   [-34,16,35],
   [-6,-16,-35],
   [-35,8,34],
   [-35,14,34],
   [-8,-14,-34],
   [-36,7],
   [-36,15],
   [36,-7,-15],
   [-36,8],
   [-36,16]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 11 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17,-2] := hm 0 13 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-8] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17,18,19,20] := hm 1 0 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,-1,-9] := hm 1 3 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22,-1,-11] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,-3,-9] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-23] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-22] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,-1,-13] := hm 1 20 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-5,-9] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-25] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-26] := hm 2 6 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-24] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-25] := hm 2 14 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-1,-15] := hm 2 17 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-7,-9] := hm 3 2 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-28] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-29] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-30] := hm 3 7 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h7 hm _s0 v0

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h10 hm _s0 v0

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h14 hm v0 _s0

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h23 hm v0 _s0

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18,19] := by
  intro v0 v1
  have _s0 : ¬p 16 := fun arg => h138 hm arg
  have _s1 : ¬p 19 := fun arg => h139 hm arg
  exact h25 hm _s0 v0 v1 _s1

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h134 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h136 hm arg)
  exact h28 hm v0 _s0 _s1

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h134 hm arg)
  exact h33 hm v0 _s0 v1

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h136 hm arg)
  exact h36 hm v0 v1 _s0

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-23] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h39 hm _s0 v0 v1

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h42 hm v0 _s0 v1

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h134 hm arg)
  exact h45 hm v0 _s0 v1

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h136 hm arg)
  exact h51 hm v0 v1 _s0

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-25] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h54 hm _s0 v0 v1

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h55 hm _s0 v0 v1

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h62 hm v0 _s0 v1

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-25] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h63 hm v0 _s0 v1

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h134 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h137 hm arg)
  exact h66 hm v0 _s0 _s1

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h135 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h136 hm arg)
  exact h75 hm v0 _s0 _s1

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h78 hm _s0 _s1 v0

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h79 hm _s0 _s1 v0

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h12 hm arg)
  have _s2 : p 29 := Classical.byContradiction (fun arg => h153 hm arg)
  exact h80 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h156 hm)

theorem decoded : (numeric data).relabel (decode 3 3) = specification 3 3 [] := by rfl

theorem covered : (specification 3 3 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 3) unsat

#print axioms covered

end Green28R06.Pair03x03

