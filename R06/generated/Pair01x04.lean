import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x04

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [2],
   [4],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [6],
   [14],
   [-15,1],
   [-15,-2],
   [15,-1,2],
   [-16,3],
   [-16,-4],
   [16,-3,4],
   [15,16],
   [-17,1],
   [-17,5],
   [17,-1,-5],
   [-17,2],
   [-17,6],
   [-18,1]]

private def chunk1 : List (List Int) :=
  [[-18,7],
   [18,-1,-7],
   [-19,3],
   [-19,5],
   [19,-3,-5],
   [-18,2,19],
   [-18,8,19],
   [-2,-8,-19],
   [-19,4,18],
   [-19,6,18],
   [-4,-6,-18],
   [-20,1],
   [-20,9],
   [20,-1,-9],
   [-21,3],
   [-21,7],
   [21,-3,-7],
   [-20,2,21],
   [-20,10,21],
   [-2,-10,-21],
   [-21,4,20],
   [-21,8,20],
   [-4,-8,-20],
   [-22,1]]

private def chunk2 : List (List Int) :=
  [[-22,11],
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
   [25,-3,-11],
   [-24,2,25],
   [-24,14,25],
   [-2,-14,-25],
   [-25,4,24],
   [-25,12,24],
   [-4,-12,-24],
   [-26,3]]

private def chunk3 : List (List Int) :=
  [[-26,13],
   [26,-3,-13],
   [-26,4],
   [-26,14]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 10 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15,-2] := hm 0 12 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-4] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15,16] := hm 0 17 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h5 hm _s0 v0

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h9 hm _s0 v0

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h13 hm v0 _s0

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h16 hm v0 _s0

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 14 := fun arg => h81 hm arg
  have _s1 : ¬p 15 := fun arg => h82 hm arg
  exact h18 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h83 hm)

theorem decoded : (numeric data).relabel (decode 1 4) = specification 1 4 [] := by rfl

theorem covered : (specification 1 4 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 4) unsat

#print axioms covered

end Green28R06.Pair01x04

