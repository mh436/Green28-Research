import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x16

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
   [-34,33],
   [-36,35],
   [-38,37],
   [6],
   [38],
   [-39,1]]

private def chunk1 : List (List Int) :=
  [[-39,-2],
   [39,-1,2],
   [-40,3],
   [-40,-4],
   [40,-3,4],
   [39,40],
   [-41,1],
   [-41,5],
   [41,-1,-5],
   [-41,2],
   [-41,6],
   [-42,1],
   [-42,7],
   [42,-1,-7],
   [-43,3],
   [-43,5],
   [43,-3,-5],
   [-42,2,43],
   [-42,8,43],
   [-2,-8,-43],
   [-43,4,42],
   [-43,6,42],
   [-4,-6,-42],
   [-44,1]]

private def chunk2 : List (List Int) :=
  [[-44,9],
   [44,-1,-9],
   [-45,3],
   [-45,7],
   [45,-3,-7],
   [-44,2,45],
   [-44,10,45],
   [-2,-10,-45],
   [-45,4,44],
   [-45,8,44],
   [-4,-8,-44],
   [-46,1],
   [-46,11],
   [46,-1,-11],
   [-47,3],
   [-47,9],
   [47,-3,-9],
   [-46,2,47],
   [-46,12,47],
   [-2,-12,-47],
   [-47,4,46],
   [-47,10,46],
   [-4,-10,-46],
   [-48,1]]

private def chunk3 : List (List Int) :=
  [[-48,13],
   [48,-1,-13],
   [-49,3],
   [-49,11],
   [49,-3,-11],
   [-48,2,49],
   [-48,14,49],
   [-2,-14,-49],
   [-49,4,48],
   [-49,12,48],
   [-4,-12,-48],
   [-50,1],
   [-50,15],
   [50,-1,-15],
   [-51,3],
   [-51,13],
   [51,-3,-13],
   [-50,2,51],
   [-50,16,51],
   [-2,-16,-51],
   [-51,4,50],
   [-51,14,50],
   [-4,-14,-50],
   [-52,1]]

private def chunk4 : List (List Int) :=
  [[-52,17],
   [52,-1,-17],
   [-53,3],
   [-53,15],
   [53,-3,-15],
   [-52,2,53],
   [-52,18,53],
   [-2,-18,-53],
   [-53,4,52],
   [-53,16,52],
   [-4,-16,-52],
   [-54,1],
   [-54,19],
   [54,-1,-19],
   [-55,3],
   [-55,17],
   [55,-3,-17],
   [-54,2,55],
   [-54,20,55],
   [-2,-20,-55],
   [-55,4,54],
   [-55,18,54],
   [-4,-18,-54],
   [-56,1]]

private def chunk5 : List (List Int) :=
  [[-56,21],
   [56,-1,-21],
   [-57,3],
   [-57,19],
   [57,-3,-19],
   [-56,2,57],
   [-56,22,57],
   [-2,-22,-57],
   [-57,4,56],
   [-57,20,56],
   [-4,-20,-56],
   [-58,1],
   [-58,23],
   [58,-1,-23],
   [-59,3],
   [-59,21],
   [59,-3,-21],
   [-58,2,59],
   [-58,24,59],
   [-2,-24,-59],
   [-59,4,58],
   [-59,22,58],
   [-4,-22,-58],
   [-60,1]]

private def chunk6 : List (List Int) :=
  [[-60,25],
   [60,-1,-25],
   [-61,3],
   [-61,23],
   [61,-3,-23],
   [-60,2,61],
   [-60,26,61],
   [-2,-26,-61],
   [-61,4,60],
   [-61,24,60],
   [-4,-24,-60],
   [-62,1],
   [-62,27],
   [62,-1,-27],
   [-63,3],
   [-63,25],
   [63,-3,-25],
   [-62,2,63],
   [-62,28,63],
   [-2,-28,-63],
   [-63,4,62],
   [-63,26,62],
   [-4,-26,-62],
   [-64,1]]

private def chunk7 : List (List Int) :=
  [[-64,29],
   [64,-1,-29],
   [-65,3],
   [-65,27],
   [65,-3,-27],
   [-64,2,65],
   [-64,30,65],
   [-2,-30,-65],
   [-65,4,64],
   [-65,28,64],
   [-4,-28,-64],
   [-66,1],
   [-66,31],
   [66,-1,-31],
   [-67,3],
   [-67,29],
   [67,-3,-29],
   [-66,2,67],
   [-66,32,67],
   [-2,-32,-67],
   [-67,4,66],
   [-67,30,66],
   [-4,-30,-66],
   [-68,1]]

private def chunk8 : List (List Int) :=
  [[-68,33],
   [68,-1,-33],
   [-69,3],
   [-69,31],
   [69,-3,-31],
   [-68,2,69],
   [-68,34,69],
   [-2,-34,-69],
   [-69,4,68],
   [-69,32,68],
   [-4,-32,-68],
   [-70,1],
   [-70,35],
   [70,-1,-35],
   [-71,3],
   [-71,33],
   [71,-3,-33],
   [-70,2,71],
   [-70,36,71],
   [-2,-36,-71],
   [-71,4,70],
   [-71,34,70],
   [-4,-34,-70],
   [-72,1]]

private def chunk9 : List (List Int) :=
  [[-72,37],
   [72,-1,-37],
   [-73,3],
   [-73,35],
   [73,-3,-35],
   [-72,2,73],
   [-72,38,73],
   [-2,-38,-73],
   [-73,4,72],
   [-73,36,72],
   [-4,-36,-72],
   [-74,3],
   [-74,37],
   [74,-3,-37],
   [-74,4],
   [-74,38]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-2] := hm 1 0 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-4] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40] := hm 1 5 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h5 hm _s0 v0

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h21 hm _s0 v0

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h25 hm v0 _s0

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h28 hm v0 _s0

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 38 := fun arg => h237 hm arg
  have _s1 : ¬p 39 := fun arg => h238 hm arg
  exact h30 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h239 hm)

theorem decoded : (numeric data).relabel (decode 1 16) = specification 1 16 [] := by rfl

theorem covered : (specification 1 16 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 16) unsat

#print axioms covered

end Green28R06.Pair01x16

