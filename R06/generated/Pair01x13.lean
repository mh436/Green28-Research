import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x13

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
   [-32,31],
   [6],
   [32],
   [-33,1],
   [-33,-2],
   [33,-1,2],
   [-34,3]]

private def chunk1 : List (List Int) :=
  [[-34,-4],
   [34,-3,4],
   [33,34],
   [-35,1],
   [-35,5],
   [35,-1,-5],
   [-35,2],
   [-35,6],
   [-36,1],
   [-36,7],
   [36,-1,-7],
   [-37,3],
   [-37,5],
   [37,-3,-5],
   [-36,2,37],
   [-36,8,37],
   [-2,-8,-37],
   [-37,4,36],
   [-37,6,36],
   [-4,-6,-36],
   [-38,1],
   [-38,9],
   [38,-1,-9],
   [-39,3]]

private def chunk2 : List (List Int) :=
  [[-39,7],
   [39,-3,-7],
   [-38,2,39],
   [-38,10,39],
   [-2,-10,-39],
   [-39,4,38],
   [-39,8,38],
   [-4,-8,-38],
   [-40,1],
   [-40,11],
   [40,-1,-11],
   [-41,3],
   [-41,9],
   [41,-3,-9],
   [-40,2,41],
   [-40,12,41],
   [-2,-12,-41],
   [-41,4,40],
   [-41,10,40],
   [-4,-10,-40],
   [-42,1],
   [-42,13],
   [42,-1,-13],
   [-43,3]]

private def chunk3 : List (List Int) :=
  [[-43,11],
   [43,-3,-11],
   [-42,2,43],
   [-42,14,43],
   [-2,-14,-43],
   [-43,4,42],
   [-43,12,42],
   [-4,-12,-42],
   [-44,1],
   [-44,15],
   [44,-1,-15],
   [-45,3],
   [-45,13],
   [45,-3,-13],
   [-44,2,45],
   [-44,16,45],
   [-2,-16,-45],
   [-45,4,44],
   [-45,14,44],
   [-4,-14,-44],
   [-46,1],
   [-46,17],
   [46,-1,-17],
   [-47,3]]

private def chunk4 : List (List Int) :=
  [[-47,15],
   [47,-3,-15],
   [-46,2,47],
   [-46,18,47],
   [-2,-18,-47],
   [-47,4,46],
   [-47,16,46],
   [-4,-16,-46],
   [-48,1],
   [-48,19],
   [48,-1,-19],
   [-49,3],
   [-49,17],
   [49,-3,-17],
   [-48,2,49],
   [-48,20,49],
   [-2,-20,-49],
   [-49,4,48],
   [-49,18,48],
   [-4,-18,-48],
   [-50,1],
   [-50,21],
   [50,-1,-21],
   [-51,3]]

private def chunk5 : List (List Int) :=
  [[-51,19],
   [51,-3,-19],
   [-50,2,51],
   [-50,22,51],
   [-2,-22,-51],
   [-51,4,50],
   [-51,20,50],
   [-4,-20,-50],
   [-52,1],
   [-52,23],
   [52,-1,-23],
   [-53,3],
   [-53,21],
   [53,-3,-21],
   [-52,2,53],
   [-52,24,53],
   [-2,-24,-53],
   [-53,4,52],
   [-53,22,52],
   [-4,-22,-52],
   [-54,1],
   [-54,25],
   [54,-1,-25],
   [-55,3]]

private def chunk6 : List (List Int) :=
  [[-55,23],
   [55,-3,-23],
   [-54,2,55],
   [-54,26,55],
   [-2,-26,-55],
   [-55,4,54],
   [-55,24,54],
   [-4,-24,-54],
   [-56,1],
   [-56,27],
   [56,-1,-27],
   [-57,3],
   [-57,25],
   [57,-3,-25],
   [-56,2,57],
   [-56,28,57],
   [-2,-28,-57],
   [-57,4,56],
   [-57,26,56],
   [-4,-26,-56],
   [-58,1],
   [-58,29],
   [58,-1,-29],
   [-59,3]]

private def chunk7 : List (List Int) :=
  [[-59,27],
   [59,-3,-27],
   [-58,2,59],
   [-58,30,59],
   [-2,-30,-59],
   [-59,4,58],
   [-59,28,58],
   [-4,-28,-58],
   [-60,1],
   [-60,31],
   [60,-1,-31],
   [-61,3],
   [-61,29],
   [61,-3,-29],
   [-60,2,61],
   [-60,32,61],
   [-2,-32,-61],
   [-61,4,60],
   [-61,30,60],
   [-4,-30,-60],
   [-62,3],
   [-62,31],
   [62,-3,-31],
   [-62,4]]

private def chunk8 : List (List Int) :=
  [[-62,32]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-2] := hm 0 21 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-4] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,34] := hm 1 2 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h5 hm _s0 v0

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h18 hm _s0 v0

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h22 hm v0 _s0

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h25 hm v0 _s0

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 32 := fun arg => h198 hm arg
  have _s1 : ¬p 33 := fun arg => h199 hm arg
  exact h27 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h200 hm)

theorem decoded : (numeric data).relabel (decode 1 13) = specification 1 13 [] := by rfl

theorem covered : (specification 1 13 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 13) unsat

#print axioms covered

end Green28R06.Pair01x13

