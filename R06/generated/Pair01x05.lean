import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x05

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
   [-16,15],
   [6],
   [16],
   [-17,1],
   [-17,-2],
   [17,-1,2],
   [-18,3],
   [-18,-4],
   [18,-3,4],
   [17,18],
   [-19,1],
   [-19,5],
   [19,-1,-5],
   [-19,2],
   [-19,6]]

private def chunk1 : List (List Int) :=
  [[-20,1],
   [-20,7],
   [20,-1,-7],
   [-21,3],
   [-21,5],
   [21,-3,-5],
   [-20,2,21],
   [-20,8,21],
   [-2,-8,-21],
   [-21,4,20],
   [-21,6,20],
   [-4,-6,-20],
   [-22,1],
   [-22,9],
   [22,-1,-9],
   [-23,3],
   [-23,7],
   [23,-3,-7],
   [-22,2,23],
   [-22,10,23],
   [-2,-10,-23],
   [-23,4,22],
   [-23,8,22],
   [-4,-8,-22]]

private def chunk2 : List (List Int) :=
  [[-24,1],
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
   [-27,11],
   [27,-3,-11],
   [-26,2,27],
   [-26,14,27],
   [-2,-14,-27],
   [-27,4,26],
   [-27,12,26],
   [-4,-12,-26]]

private def chunk3 : List (List Int) :=
  [[-28,1],
   [-28,15],
   [28,-1,-15],
   [-29,3],
   [-29,13],
   [29,-3,-13],
   [-28,2,29],
   [-28,16,29],
   [-2,-16,-29],
   [-29,4,28],
   [-29,14,28],
   [-4,-14,-28],
   [-30,3],
   [-30,15],
   [30,-3,-15],
   [-30,4],
   [-30,16]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 11 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17,-2] := hm 0 13 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-4] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17,18] := hm 0 18 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h5 hm _s0 v0

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h10 hm _s0 v0

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h14 hm v0 _s0

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h17 hm v0 _s0

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 16 := fun arg => h94 hm arg
  have _s1 : ¬p 17 := fun arg => h95 hm arg
  exact h19 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h96 hm)

theorem decoded : (numeric data).relabel (decode 1 5) = specification 1 5 [] := by rfl

theorem covered : (specification 1 5 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 5) unsat

#print axioms covered

end Green28R06.Pair01x05

