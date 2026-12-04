import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x04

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
   [8],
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
   [17,18,19],
   [-20,1],
   [-20,7]]

private def chunk1 : List (List Int) :=
  [[20,-1,-7],
   [-20,2],
   [-20,8],
   [-21,1],
   [-21,9],
   [21,-1,-9],
   [-22,3],
   [-22,7],
   [22,-3,-7],
   [-21,2,22],
   [-21,10,22],
   [-2,-10,-22],
   [-22,4,21],
   [-22,8,21],
   [-4,-8,-21],
   [-23,1],
   [-23,11],
   [23,-1,-11],
   [-24,3],
   [-24,9],
   [24,-3,-9],
   [-25,5],
   [-25,7],
   [25,-5,-7]]

private def chunk2 : List (List Int) :=
  [[-23,2,24,25],
   [-23,12,24,25],
   [-2,-12,-24],
   [-2,-12,-25],
   [-24,4,23,25],
   [-24,10,23,25],
   [-4,-10,-23],
   [-4,-10,-25],
   [-25,6,23,24],
   [-25,8,23,24],
   [-6,-8,-23],
   [-6,-8,-24],
   [-26,1],
   [-26,13],
   [26,-1,-13],
   [-27,3],
   [-27,11],
   [27,-3,-11],
   [-28,5],
   [-28,9],
   [28,-5,-9],
   [-26,2,27,28],
   [-26,14,27,28],
   [-2,-14,-27]]

private def chunk3 : List (List Int) :=
  [[-2,-14,-28],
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
   [-31,11],
   [31,-5,-11],
   [-29,2,30,31],
   [-29,16,30,31],
   [-2,-16,-30],
   [-2,-16,-31],
   [-30,4,29,31],
   [-30,14,29,31]]

private def chunk4 : List (List Int) :=
  [[-4,-14,-29],
   [-4,-14,-31],
   [-31,6,29,30],
   [-31,12,29,30],
   [-6,-12,-29],
   [-6,-12,-30],
   [-32,3],
   [-32,15],
   [32,-3,-15],
   [-33,5],
   [-33,13],
   [33,-5,-13],
   [-32,4,33],
   [-32,16,33],
   [-4,-16,-33],
   [-33,6,32],
   [-33,14,32],
   [-6,-14,-32],
   [-34,5],
   [-34,15],
   [34,-5,-15],
   [-34,6],
   [-34,16]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 11 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17,-2] := hm 0 13 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,3] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-4] := hm 0 16 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19,-6] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17,18,19] := hm 0 21 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20,-1,-7] := hm 1 0 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,9] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,-1,-9] := hm 1 5 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22,-3,-7] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-22] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,4,21] := hm 1 12 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,-1,-11] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,-3,-9] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,-5,-7] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-24] := hm 2 2 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-23] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-24] := hm 2 11 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h6 hm _s0 v0

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h10 hm _s0 v0

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h14 hm v0 _s0

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h20 hm v0 _s0

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h124 hm arg
  have _s1 : ¬p 18 := fun arg => h125 hm arg
  exact h22 hm _s0 v0 _s1

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h126 hm arg)
  exact h16 hm _s0 v0

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h126 hm arg)
  exact h17 hm _s0 v0

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h120 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h122 hm arg)
  exact h25 hm v0 _s0 _s1

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h120 hm arg)
  exact h30 hm v0 _s0 v1

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h127 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h122 hm arg)
  exact h33 hm v0 _s0 _s1

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 21 := Classical.byContradiction (fun arg => h131 hm arg)
  exact h36 hm _s0 v0 _s1

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 21 := Classical.byContradiction (fun arg => h131 hm arg)
  have _s1 : ¬p 3 := fun arg => h128 hm arg
  exact h37 hm _s0 _s1 v0

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 20 := Classical.byContradiction (fun arg => h133 hm arg)
  exact h29 hm _s0 v0

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h120 hm arg)
  exact h42 hm v0 _s0 v1

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h127 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h134 hm arg)
  exact h45 hm v0 _s0 _s1

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h121 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h122 hm arg)
  exact h48 hm v0 _s0 _s1

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h136 hm arg)
  exact h51 hm _s0 v0 _s1

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h59 hm _s0 _s1 v0

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h139 hm arg
  exact h135 hm _s0 v0

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s2 : p 23 := Classical.byContradiction (fun arg => h136 hm arg)
  exact h60 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h141 hm)

theorem decoded : (numeric data).relabel (decode 2 4) = specification 2 4 [] := by rfl

theorem covered : (specification 2 4 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 4) unsat

#print axioms covered

end Green28R06.Pair02x04

