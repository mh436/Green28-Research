import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x12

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
   [-24,23],
   [-26,25],
   [-28,27],
   [-30,29],
   [6],
   [30],
   [-31,1],
   [-31,-2],
   [31,-1,2],
   [-32,3],
   [-32,-4]]

private def chunk1 : List (List Int) :=
  [[32,-3,4],
   [31,32],
   [-33,1],
   [-33,5],
   [33,-1,-5],
   [-33,2],
   [-33,6],
   [-34,1],
   [-34,7],
   [34,-1,-7],
   [-35,3],
   [-35,5],
   [35,-3,-5],
   [-34,2,35],
   [-34,8,35],
   [-2,-8,-35],
   [-35,4,34],
   [-35,6,34],
   [-4,-6,-34],
   [-36,1],
   [-36,9],
   [36,-1,-9],
   [-37,3],
   [-37,7]]

private def chunk2 : List (List Int) :=
  [[37,-3,-7],
   [-36,2,37],
   [-36,10,37],
   [-2,-10,-37],
   [-37,4,36],
   [-37,8,36],
   [-4,-8,-36],
   [-38,1],
   [-38,11],
   [38,-1,-11],
   [-39,3],
   [-39,9],
   [39,-3,-9],
   [-38,2,39],
   [-38,12,39],
   [-2,-12,-39],
   [-39,4,38],
   [-39,10,38],
   [-4,-10,-38],
   [-40,1],
   [-40,13],
   [40,-1,-13],
   [-41,3],
   [-41,11]]

private def chunk3 : List (List Int) :=
  [[41,-3,-11],
   [-40,2,41],
   [-40,14,41],
   [-2,-14,-41],
   [-41,4,40],
   [-41,12,40],
   [-4,-12,-40],
   [-42,1],
   [-42,15],
   [42,-1,-15],
   [-43,3],
   [-43,13],
   [43,-3,-13],
   [-42,2,43],
   [-42,16,43],
   [-2,-16,-43],
   [-43,4,42],
   [-43,14,42],
   [-4,-14,-42],
   [-44,1],
   [-44,17],
   [44,-1,-17],
   [-45,3],
   [-45,15]]

private def chunk4 : List (List Int) :=
  [[45,-3,-15],
   [-44,2,45],
   [-44,18,45],
   [-2,-18,-45],
   [-45,4,44],
   [-45,16,44],
   [-4,-16,-44],
   [-46,1],
   [-46,19],
   [46,-1,-19],
   [-47,3],
   [-47,17],
   [47,-3,-17],
   [-46,2,47],
   [-46,20,47],
   [-2,-20,-47],
   [-47,4,46],
   [-47,18,46],
   [-4,-18,-46],
   [-48,1],
   [-48,21],
   [48,-1,-21],
   [-49,3],
   [-49,19]]

private def chunk5 : List (List Int) :=
  [[49,-3,-19],
   [-48,2,49],
   [-48,22,49],
   [-2,-22,-49],
   [-49,4,48],
   [-49,20,48],
   [-4,-20,-48],
   [-50,1],
   [-50,23],
   [50,-1,-23],
   [-51,3],
   [-51,21],
   [51,-3,-21],
   [-50,2,51],
   [-50,24,51],
   [-2,-24,-51],
   [-51,4,50],
   [-51,22,50],
   [-4,-22,-50],
   [-52,1],
   [-52,25],
   [52,-1,-25],
   [-53,3],
   [-53,23]]

private def chunk6 : List (List Int) :=
  [[53,-3,-23],
   [-52,2,53],
   [-52,26,53],
   [-2,-26,-53],
   [-53,4,52],
   [-53,24,52],
   [-4,-24,-52],
   [-54,1],
   [-54,27],
   [54,-1,-27],
   [-55,3],
   [-55,25],
   [55,-3,-25],
   [-54,2,55],
   [-54,28,55],
   [-2,-28,-55],
   [-55,4,54],
   [-55,26,54],
   [-4,-26,-54],
   [-56,1],
   [-56,29],
   [56,-1,-29],
   [-57,3],
   [-57,27]]

private def chunk7 : List (List Int) :=
  [[57,-3,-27],
   [-56,2,57],
   [-56,30,57],
   [-2,-30,-57],
   [-57,4,56],
   [-57,28,56],
   [-4,-28,-56],
   [-58,3],
   [-58,29],
   [58,-3,-29],
   [-58,4],
   [-58,30]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-2] := hm 0 20 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-4] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,32] := hm 1 1 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h5 hm _s0 v0

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h17 hm _s0 v0

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h21 hm v0 _s0

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h24 hm v0 _s0

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 30 := fun arg => h185 hm arg
  have _s1 : ¬p 31 := fun arg => h186 hm arg
  exact h26 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h187 hm)

theorem decoded : (numeric data).relabel (decode 1 12) = specification 1 12 [] := by rfl

theorem covered : (specification 1 12 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 12) unsat

#print axioms covered

end Green28R06.Pair01x12

