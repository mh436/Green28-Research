import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x01

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [2],
   [4],
   [-6,5],
   [-8,7],
   [6],
   [8],
   [-9,1],
   [-9,-2],
   [9,-1,2],
   [-10,3],
   [-10,-4],
   [10,-3,4],
   [9,10],
   [-11,1],
   [-11,5],
   [11,-1,-5],
   [-11,2],
   [-11,6],
   [-12,1],
   [-12,7],
   [12,-1,-7],
   [-13,3]]

private def chunk1 : List (List Int) :=
  [[-13,5],
   [13,-3,-5],
   [-12,2,13],
   [-12,8,13],
   [-2,-8,-13],
   [-13,4,12],
   [-13,6,12],
   [-4,-6,-12],
   [-14,3],
   [-14,7],
   [14,-3,-7],
   [-14,4],
   [-14,8]]

def data : Chunked := [chunk0,chunk1]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 7 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-2] := hm 0 9 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-4] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9,10] := hm 0 14 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h10 hm v0 _s0

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h13 hm v0 _s0

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 8 := fun arg => h42 hm arg
  have _s1 : ¬p 9 := fun arg => h43 hm arg
  exact h15 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h44 hm)

theorem decoded : (numeric data).relabel (decode 1 1) = specification 1 1 [] := by rfl

theorem covered : (specification 1 1 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 1) unsat

#print axioms covered

end Green28R06.Pair01x01

