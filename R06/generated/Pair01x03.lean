import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x03

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [2],
   [4],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [6],
   [12],
   [-13,1],
   [-13,-2],
   [13,-1,2],
   [-14,3],
   [-14,-4],
   [14,-3,4],
   [13,14],
   [-15,1],
   [-15,5],
   [15,-1,-5],
   [-15,2],
   [-15,6],
   [-16,1],
   [-16,7]]

private def chunk1 : List (List Int) :=
  [[16,-1,-7],
   [-17,3],
   [-17,5],
   [17,-3,-5],
   [-16,2,17],
   [-16,8,17],
   [-2,-8,-17],
   [-17,4,16],
   [-17,6,16],
   [-4,-6,-16],
   [-18,1],
   [-18,9],
   [18,-1,-9],
   [-19,3],
   [-19,7],
   [19,-3,-7],
   [-18,2,19],
   [-18,10,19],
   [-2,-10,-19],
   [-19,4,18],
   [-19,8,18],
   [-4,-8,-18],
   [-20,1],
   [-20,11]]

private def chunk2 : List (List Int) :=
  [[20,-1,-11],
   [-21,3],
   [-21,9],
   [21,-3,-9],
   [-20,2,21],
   [-20,12,21],
   [-2,-12,-21],
   [-21,4,20],
   [-21,10,20],
   [-4,-10,-20],
   [-22,3],
   [-22,11],
   [22,-3,-11],
   [-22,4],
   [-22,12]]

def data : Chunked := [chunk0,chunk1,chunk2]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 9 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13,-2] := hm 0 11 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-4] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13,14] := hm 0 16 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h5 hm _s0 v0

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h8 hm _s0 v0

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h12 hm v0 _s0

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h15 hm v0 _s0

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 12 := fun arg => h68 hm arg
  have _s1 : ¬p 13 := fun arg => h69 hm arg
  exact h17 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h70 hm)

theorem decoded : (numeric data).relabel (decode 1 3) = specification 1 3 [] := by rfl

theorem covered : (specification 1 3 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 3) unsat

#print axioms covered

end Green28R06.Pair01x03

