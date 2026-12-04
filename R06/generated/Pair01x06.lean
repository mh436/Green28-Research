import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x06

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
   [-18,17],
   [6],
   [18],
   [-19,1],
   [-19,-2],
   [19,-1,2],
   [-20,3],
   [-20,-4],
   [20,-3,4],
   [19,20],
   [-21,1],
   [-21,5],
   [21,-1,-5],
   [-21,2]]

private def chunk1 : List (List Int) :=
  [[-21,6],
   [-22,1],
   [-22,7],
   [22,-1,-7],
   [-23,3],
   [-23,5],
   [23,-3,-5],
   [-22,2,23],
   [-22,8,23],
   [-2,-8,-23],
   [-23,4,22],
   [-23,6,22],
   [-4,-6,-22],
   [-24,1],
   [-24,9],
   [24,-1,-9],
   [-25,3],
   [-25,7],
   [25,-3,-7],
   [-24,2,25],
   [-24,10,25],
   [-2,-10,-25],
   [-25,4,24],
   [-25,8,24]]

private def chunk2 : List (List Int) :=
  [[-4,-8,-24],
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
   [-29,3],
   [-29,11],
   [29,-3,-11],
   [-28,2,29],
   [-28,14,29],
   [-2,-14,-29],
   [-29,4,28],
   [-29,12,28]]

private def chunk3 : List (List Int) :=
  [[-4,-12,-28],
   [-30,1],
   [-30,15],
   [30,-1,-15],
   [-31,3],
   [-31,13],
   [31,-3,-13],
   [-30,2,31],
   [-30,16,31],
   [-2,-16,-31],
   [-31,4,30],
   [-31,14,30],
   [-4,-14,-30],
   [-32,1],
   [-32,17],
   [32,-1,-17],
   [-33,3],
   [-33,15],
   [33,-3,-15],
   [-32,2,33],
   [-32,18,33],
   [-2,-18,-33],
   [-33,4,32],
   [-33,16,32]]

private def chunk4 : List (List Int) :=
  [[-4,-16,-32],
   [-34,3],
   [-34,17],
   [34,-3,-17],
   [-34,4],
   [-34,18]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19,-2] := hm 0 14 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-4] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19,20] := hm 0 19 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h5 hm _s0 v0

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h11 hm _s0 v0

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h15 hm v0 _s0

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h18 hm v0 _s0

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 18 := fun arg => h107 hm arg
  have _s1 : ¬p 19 := fun arg => h108 hm arg
  exact h20 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h109 hm)

theorem decoded : (numeric data).relabel (decode 1 6) = specification 1 6 [] := by rfl

theorem covered : (specification 1 6 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 6) unsat

#print axioms covered

end Green28R06.Pair01x06

