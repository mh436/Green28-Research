import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x08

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
   [-20,19],
   [-22,21],
   [6],
   [22],
   [-23,1],
   [-23,-2],
   [23,-1,2],
   [-24,3],
   [-24,-4],
   [24,-3,4],
   [23,24],
   [-25,1],
   [-25,5]]

private def chunk1 : List (List Int) :=
  [[25,-1,-5],
   [-25,2],
   [-25,6],
   [-26,1],
   [-26,7],
   [26,-1,-7],
   [-27,3],
   [-27,5],
   [27,-3,-5],
   [-26,2,27],
   [-26,8,27],
   [-2,-8,-27],
   [-27,4,26],
   [-27,6,26],
   [-4,-6,-26],
   [-28,1],
   [-28,9],
   [28,-1,-9],
   [-29,3],
   [-29,7],
   [29,-3,-7],
   [-28,2,29],
   [-28,10,29],
   [-2,-10,-29]]

private def chunk2 : List (List Int) :=
  [[-29,4,28],
   [-29,8,28],
   [-4,-8,-28],
   [-30,1],
   [-30,11],
   [30,-1,-11],
   [-31,3],
   [-31,9],
   [31,-3,-9],
   [-30,2,31],
   [-30,12,31],
   [-2,-12,-31],
   [-31,4,30],
   [-31,10,30],
   [-4,-10,-30],
   [-32,1],
   [-32,13],
   [32,-1,-13],
   [-33,3],
   [-33,11],
   [33,-3,-11],
   [-32,2,33],
   [-32,14,33],
   [-2,-14,-33]]

private def chunk3 : List (List Int) :=
  [[-33,4,32],
   [-33,12,32],
   [-4,-12,-32],
   [-34,1],
   [-34,15],
   [34,-1,-15],
   [-35,3],
   [-35,13],
   [35,-3,-13],
   [-34,2,35],
   [-34,16,35],
   [-2,-16,-35],
   [-35,4,34],
   [-35,14,34],
   [-4,-14,-34],
   [-36,1],
   [-36,17],
   [36,-1,-17],
   [-37,3],
   [-37,15],
   [37,-3,-15],
   [-36,2,37],
   [-36,18,37],
   [-2,-18,-37]]

private def chunk4 : List (List Int) :=
  [[-37,4,36],
   [-37,16,36],
   [-4,-16,-36],
   [-38,1],
   [-38,19],
   [38,-1,-19],
   [-39,3],
   [-39,17],
   [39,-3,-17],
   [-38,2,39],
   [-38,20,39],
   [-2,-20,-39],
   [-39,4,38],
   [-39,18,38],
   [-4,-18,-38],
   [-40,1],
   [-40,21],
   [40,-1,-21],
   [-41,3],
   [-41,19],
   [41,-3,-19],
   [-40,2,41],
   [-40,22,41],
   [-2,-22,-41]]

private def chunk5 : List (List Int) :=
  [[-41,4,40],
   [-41,20,40],
   [-4,-20,-40],
   [-42,3],
   [-42,21],
   [42,-3,-21],
   [-42,4],
   [-42,22]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,-2] := hm 0 16 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-4] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,24] := hm 0 21 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h5 hm _s0 v0

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h13 hm _s0 v0

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h17 hm v0 _s0

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h20 hm v0 _s0

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 22 := fun arg => h133 hm arg
  have _s1 : ¬p 23 := fun arg => h134 hm arg
  exact h22 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h135 hm)

theorem decoded : (numeric data).relabel (decode 1 8) = specification 1 8 [] := by rfl

theorem covered : (specification 1 8 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 8) unsat

#print axioms covered

end Green28R06.Pair01x08

