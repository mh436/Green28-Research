import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x03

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
   [8],
   [14],
   [-15,1],
   [-15,-2],
   [15,-1,2],
   [-16,3],
   [-16,-4],
   [16,-3,4],
   [-17,5],
   [-17,-6],
   [17,-5,6],
   [15,16,17],
   [-18,1],
   [-18,7],
   [18,-1,-7]]

private def chunk1 : List (List Int) :=
  [[-18,2],
   [-18,8],
   [-19,1],
   [-19,9],
   [19,-1,-9],
   [-20,3],
   [-20,7],
   [20,-3,-7],
   [-19,2,20],
   [-19,10,20],
   [-2,-10,-20],
   [-20,4,19],
   [-20,8,19],
   [-4,-8,-19],
   [-21,1],
   [-21,11],
   [21,-1,-11],
   [-22,3],
   [-22,9],
   [22,-3,-9],
   [-23,5],
   [-23,7],
   [23,-5,-7],
   [-21,2,22,23]]

private def chunk2 : List (List Int) :=
  [[-21,12,22,23],
   [-2,-12,-22],
   [-2,-12,-23],
   [-22,4,21,23],
   [-22,10,21,23],
   [-4,-10,-21],
   [-4,-10,-23],
   [-23,6,21,22],
   [-23,8,21,22],
   [-6,-8,-21],
   [-6,-8,-22],
   [-24,1],
   [-24,13],
   [24,-1,-13],
   [-25,3],
   [-25,11],
   [25,-3,-11],
   [-26,5],
   [-26,9],
   [26,-5,-9],
   [-24,2,25,26],
   [-24,14,25,26],
   [-2,-14,-25],
   [-2,-14,-26]]

private def chunk3 : List (List Int) :=
  [[-25,4,24,26],
   [-25,12,24,26],
   [-4,-12,-24],
   [-4,-12,-26],
   [-26,6,24,25],
   [-26,10,24,25],
   [-6,-10,-24],
   [-6,-10,-25],
   [-27,3],
   [-27,13],
   [27,-3,-13],
   [-28,5],
   [-28,11],
   [28,-5,-11],
   [-27,4,28],
   [-27,14,28],
   [-4,-14,-28],
   [-28,6,27],
   [-28,12,27],
   [-6,-12,-27],
   [-29,5],
   [-29,13],
   [29,-5,-13],
   [-29,6]]

private def chunk4 : List (List Int) :=
  [[-29,14]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 10 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15,-2] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,3] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-4] := hm 0 15 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17,-6] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15,16,17] := hm 0 20 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18,-1,-7] := hm 0 23 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19,9] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19,-1,-9] := hm 1 4 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20,-3,-7] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-20] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,4,19] := hm 1 11 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,-1,-11] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22,-3,-9] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,-5,-7] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-22] := hm 2 1 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-21] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-22] := hm 2 10 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h6 hm _s0 v0

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h9 hm _s0 v0

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h13 hm v0 _s0

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h19 hm v0 _s0

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h102 hm arg
  have _s1 : ¬p 16 := fun arg => h103 hm arg
  exact h21 hm _s0 v0 _s1

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h104 hm arg)
  exact h15 hm _s0 v0

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h104 hm arg)
  exact h16 hm _s0 v0

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h98 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h100 hm arg)
  exact h24 hm v0 _s0 _s1

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h98 hm arg)
  exact h29 hm v0 _s0 v1

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h105 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h100 hm arg)
  exact h32 hm v0 _s0 _s1

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h109 hm arg)
  exact h35 hm _s0 v0 _s1

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h109 hm arg)
  have _s1 : ¬p 3 := fun arg => h106 hm arg
  exact h36 hm _s0 _s1 v0

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h111 hm arg)
  exact h28 hm _s0 v0

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h98 hm arg)
  exact h41 hm v0 _s0 v1

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h105 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h112 hm arg)
  exact h44 hm v0 _s0 _s1

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h99 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h100 hm arg)
  exact h47 hm v0 _s0 _s1

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 21 := Classical.byContradiction (fun arg => h114 hm arg)
  exact h50 hm _s0 v0 _s1

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h58 hm _s0 _s1 v0

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h117 hm arg
  exact h113 hm _s0 v0

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s2 : p 21 := Classical.byContradiction (fun arg => h114 hm arg)
  exact h59 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h119 hm)

theorem decoded : (numeric data).relabel (decode 2 3) = specification 2 3 [] := by rfl

theorem covered : (specification 2 3 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 3) unsat

#print axioms covered

end Green28R06.Pair02x03

