import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x17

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
   [-40,39],
   [6],
   [40]]

private def chunk1 : List (List Int) :=
  [[-41,1],
   [-41,-2],
   [41,-1,2],
   [-42,3],
   [-42,-4],
   [42,-3,4],
   [41,42],
   [-43,1],
   [-43,5],
   [43,-1,-5],
   [-43,2],
   [-43,6],
   [-44,1],
   [-44,7],
   [44,-1,-7],
   [-45,3],
   [-45,5],
   [45,-3,-5],
   [-44,2,45],
   [-44,8,45],
   [-2,-8,-45],
   [-45,4,44],
   [-45,6,44],
   [-4,-6,-44]]

private def chunk2 : List (List Int) :=
  [[-46,1],
   [-46,9],
   [46,-1,-9],
   [-47,3],
   [-47,7],
   [47,-3,-7],
   [-46,2,47],
   [-46,10,47],
   [-2,-10,-47],
   [-47,4,46],
   [-47,8,46],
   [-4,-8,-46],
   [-48,1],
   [-48,11],
   [48,-1,-11],
   [-49,3],
   [-49,9],
   [49,-3,-9],
   [-48,2,49],
   [-48,12,49],
   [-2,-12,-49],
   [-49,4,48],
   [-49,10,48],
   [-4,-10,-48]]

private def chunk3 : List (List Int) :=
  [[-50,1],
   [-50,13],
   [50,-1,-13],
   [-51,3],
   [-51,11],
   [51,-3,-11],
   [-50,2,51],
   [-50,14,51],
   [-2,-14,-51],
   [-51,4,50],
   [-51,12,50],
   [-4,-12,-50],
   [-52,1],
   [-52,15],
   [52,-1,-15],
   [-53,3],
   [-53,13],
   [53,-3,-13],
   [-52,2,53],
   [-52,16,53],
   [-2,-16,-53],
   [-53,4,52],
   [-53,14,52],
   [-4,-14,-52]]

private def chunk4 : List (List Int) :=
  [[-54,1],
   [-54,17],
   [54,-1,-17],
   [-55,3],
   [-55,15],
   [55,-3,-15],
   [-54,2,55],
   [-54,18,55],
   [-2,-18,-55],
   [-55,4,54],
   [-55,16,54],
   [-4,-16,-54],
   [-56,1],
   [-56,19],
   [56,-1,-19],
   [-57,3],
   [-57,17],
   [57,-3,-17],
   [-56,2,57],
   [-56,20,57],
   [-2,-20,-57],
   [-57,4,56],
   [-57,18,56],
   [-4,-18,-56]]

private def chunk5 : List (List Int) :=
  [[-58,1],
   [-58,21],
   [58,-1,-21],
   [-59,3],
   [-59,19],
   [59,-3,-19],
   [-58,2,59],
   [-58,22,59],
   [-2,-22,-59],
   [-59,4,58],
   [-59,20,58],
   [-4,-20,-58],
   [-60,1],
   [-60,23],
   [60,-1,-23],
   [-61,3],
   [-61,21],
   [61,-3,-21],
   [-60,2,61],
   [-60,24,61],
   [-2,-24,-61],
   [-61,4,60],
   [-61,22,60],
   [-4,-22,-60]]

private def chunk6 : List (List Int) :=
  [[-62,1],
   [-62,25],
   [62,-1,-25],
   [-63,3],
   [-63,23],
   [63,-3,-23],
   [-62,2,63],
   [-62,26,63],
   [-2,-26,-63],
   [-63,4,62],
   [-63,24,62],
   [-4,-24,-62],
   [-64,1],
   [-64,27],
   [64,-1,-27],
   [-65,3],
   [-65,25],
   [65,-3,-25],
   [-64,2,65],
   [-64,28,65],
   [-2,-28,-65],
   [-65,4,64],
   [-65,26,64],
   [-4,-26,-64]]

private def chunk7 : List (List Int) :=
  [[-66,1],
   [-66,29],
   [66,-1,-29],
   [-67,3],
   [-67,27],
   [67,-3,-27],
   [-66,2,67],
   [-66,30,67],
   [-2,-30,-67],
   [-67,4,66],
   [-67,28,66],
   [-4,-28,-66],
   [-68,1],
   [-68,31],
   [68,-1,-31],
   [-69,3],
   [-69,29],
   [69,-3,-29],
   [-68,2,69],
   [-68,32,69],
   [-2,-32,-69],
   [-69,4,68],
   [-69,30,68],
   [-4,-30,-68]]

private def chunk8 : List (List Int) :=
  [[-70,1],
   [-70,33],
   [70,-1,-33],
   [-71,3],
   [-71,31],
   [71,-3,-31],
   [-70,2,71],
   [-70,34,71],
   [-2,-34,-71],
   [-71,4,70],
   [-71,32,70],
   [-4,-32,-70],
   [-72,1],
   [-72,35],
   [72,-1,-35],
   [-73,3],
   [-73,33],
   [73,-3,-33],
   [-72,2,73],
   [-72,36,73],
   [-2,-36,-73],
   [-73,4,72],
   [-73,34,72],
   [-4,-34,-72]]

private def chunk9 : List (List Int) :=
  [[-74,1],
   [-74,37],
   [74,-1,-37],
   [-75,3],
   [-75,35],
   [75,-3,-35],
   [-74,2,75],
   [-74,38,75],
   [-2,-38,-75],
   [-75,4,74],
   [-75,36,74],
   [-4,-36,-74],
   [-76,1],
   [-76,39],
   [76,-1,-39],
   [-77,3],
   [-77,37],
   [77,-3,-37],
   [-76,2,77],
   [-76,40,77],
   [-2,-40,-77],
   [-77,4,76],
   [-77,38,76],
   [-4,-38,-76]]

private def chunk10 : List (List Int) :=
  [[-78,3],
   [-78,39],
   [78,-3,-39],
   [-78,4],
   [-78,40]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-2] := hm 1 1 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-4] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42] := hm 1 6 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h5 hm _s0 v0

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h22 hm _s0 v0

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h26 hm v0 _s0

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h29 hm v0 _s0

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 40 := fun arg => h250 hm arg
  have _s1 : ¬p 41 := fun arg => h251 hm arg
  exact h31 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h252 hm)

theorem decoded : (numeric data).relabel (decode 1 17) = specification 1 17 [] := by rfl

theorem covered : (specification 1 17 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 17) unsat

#print axioms covered

end Green28R06.Pair01x17

