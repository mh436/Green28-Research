import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x02

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [2],
   [4],
   [-6,5],
   [-8,7],
   [-10,9],
   [6],
   [10],
   [-11,1],
   [-11,-2],
   [11,-1,2],
   [-12,3],
   [-12,-4],
   [12,-3,4],
   [11,12],
   [-13,1],
   [-13,5],
   [13,-1,-5],
   [-13,2],
   [-13,6],
   [-14,1],
   [-14,7],
   [14,-1,-7]]

private def chunk1 : List (List Int) :=
  [[-15,3],
   [-15,5],
   [15,-3,-5],
   [-14,2,15],
   [-14,8,15],
   [-2,-8,-15],
   [-15,4,14],
   [-15,6,14],
   [-4,-6,-14],
   [-16,1],
   [-16,9],
   [16,-1,-9],
   [-17,3],
   [-17,7],
   [17,-3,-7],
   [-16,2,17],
   [-16,10,17],
   [-2,-10,-17],
   [-17,4,16],
   [-17,8,16],
   [-4,-8,-16],
   [-18,3],
   [-18,9],
   [18,-3,-9]]

private def chunk2 : List (List Int) :=
  [[-18,4],
   [-18,10]]

def data : Chunked := [chunk0,chunk1,chunk2]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 8 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11,-2] := hm 0 10 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-4] := hm 0 13 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11,12] := hm 0 15 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h5 hm _s0 v0

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h11 hm v0 _s0

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h14 hm v0 _s0

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 10 := fun arg => h55 hm arg
  have _s1 : ¬p 11 := fun arg => h56 hm arg
  exact h16 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h57 hm)

theorem decoded : (numeric data).relabel (decode 1 2) = specification 1 2 [] := by rfl

theorem covered : (specification 1 2 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 2) unsat

#print axioms covered

end Green28R06.Pair01x02

