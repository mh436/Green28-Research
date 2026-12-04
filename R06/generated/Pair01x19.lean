import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x19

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
   [-42,41],
   [-44,43]]

private def chunk1 : List (List Int) :=
  [[6],
   [44],
   [-45,1],
   [-45,-2],
   [45,-1,2],
   [-46,3],
   [-46,-4],
   [46,-3,4],
   [45,46],
   [-47,1],
   [-47,5],
   [47,-1,-5],
   [-47,2],
   [-47,6],
   [-48,1],
   [-48,7],
   [48,-1,-7],
   [-49,3],
   [-49,5],
   [49,-3,-5],
   [-48,2,49],
   [-48,8,49],
   [-2,-8,-49],
   [-49,4,48]]

private def chunk2 : List (List Int) :=
  [[-49,6,48],
   [-4,-6,-48],
   [-50,1],
   [-50,9],
   [50,-1,-9],
   [-51,3],
   [-51,7],
   [51,-3,-7],
   [-50,2,51],
   [-50,10,51],
   [-2,-10,-51],
   [-51,4,50],
   [-51,8,50],
   [-4,-8,-50],
   [-52,1],
   [-52,11],
   [52,-1,-11],
   [-53,3],
   [-53,9],
   [53,-3,-9],
   [-52,2,53],
   [-52,12,53],
   [-2,-12,-53],
   [-53,4,52]]

private def chunk3 : List (List Int) :=
  [[-53,10,52],
   [-4,-10,-52],
   [-54,1],
   [-54,13],
   [54,-1,-13],
   [-55,3],
   [-55,11],
   [55,-3,-11],
   [-54,2,55],
   [-54,14,55],
   [-2,-14,-55],
   [-55,4,54],
   [-55,12,54],
   [-4,-12,-54],
   [-56,1],
   [-56,15],
   [56,-1,-15],
   [-57,3],
   [-57,13],
   [57,-3,-13],
   [-56,2,57],
   [-56,16,57],
   [-2,-16,-57],
   [-57,4,56]]

private def chunk4 : List (List Int) :=
  [[-57,14,56],
   [-4,-14,-56],
   [-58,1],
   [-58,17],
   [58,-1,-17],
   [-59,3],
   [-59,15],
   [59,-3,-15],
   [-58,2,59],
   [-58,18,59],
   [-2,-18,-59],
   [-59,4,58],
   [-59,16,58],
   [-4,-16,-58],
   [-60,1],
   [-60,19],
   [60,-1,-19],
   [-61,3],
   [-61,17],
   [61,-3,-17],
   [-60,2,61],
   [-60,20,61],
   [-2,-20,-61],
   [-61,4,60]]

private def chunk5 : List (List Int) :=
  [[-61,18,60],
   [-4,-18,-60],
   [-62,1],
   [-62,21],
   [62,-1,-21],
   [-63,3],
   [-63,19],
   [63,-3,-19],
   [-62,2,63],
   [-62,22,63],
   [-2,-22,-63],
   [-63,4,62],
   [-63,20,62],
   [-4,-20,-62],
   [-64,1],
   [-64,23],
   [64,-1,-23],
   [-65,3],
   [-65,21],
   [65,-3,-21],
   [-64,2,65],
   [-64,24,65],
   [-2,-24,-65],
   [-65,4,64]]

private def chunk6 : List (List Int) :=
  [[-65,22,64],
   [-4,-22,-64],
   [-66,1],
   [-66,25],
   [66,-1,-25],
   [-67,3],
   [-67,23],
   [67,-3,-23],
   [-66,2,67],
   [-66,26,67],
   [-2,-26,-67],
   [-67,4,66],
   [-67,24,66],
   [-4,-24,-66],
   [-68,1],
   [-68,27],
   [68,-1,-27],
   [-69,3],
   [-69,25],
   [69,-3,-25],
   [-68,2,69],
   [-68,28,69],
   [-2,-28,-69],
   [-69,4,68]]

private def chunk7 : List (List Int) :=
  [[-69,26,68],
   [-4,-26,-68],
   [-70,1],
   [-70,29],
   [70,-1,-29],
   [-71,3],
   [-71,27],
   [71,-3,-27],
   [-70,2,71],
   [-70,30,71],
   [-2,-30,-71],
   [-71,4,70],
   [-71,28,70],
   [-4,-28,-70],
   [-72,1],
   [-72,31],
   [72,-1,-31],
   [-73,3],
   [-73,29],
   [73,-3,-29],
   [-72,2,73],
   [-72,32,73],
   [-2,-32,-73],
   [-73,4,72]]

private def chunk8 : List (List Int) :=
  [[-73,30,72],
   [-4,-30,-72],
   [-74,1],
   [-74,33],
   [74,-1,-33],
   [-75,3],
   [-75,31],
   [75,-3,-31],
   [-74,2,75],
   [-74,34,75],
   [-2,-34,-75],
   [-75,4,74],
   [-75,32,74],
   [-4,-32,-74],
   [-76,1],
   [-76,35],
   [76,-1,-35],
   [-77,3],
   [-77,33],
   [77,-3,-33],
   [-76,2,77],
   [-76,36,77],
   [-2,-36,-77],
   [-77,4,76]]

private def chunk9 : List (List Int) :=
  [[-77,34,76],
   [-4,-34,-76],
   [-78,1],
   [-78,37],
   [78,-1,-37],
   [-79,3],
   [-79,35],
   [79,-3,-35],
   [-78,2,79],
   [-78,38,79],
   [-2,-38,-79],
   [-79,4,78],
   [-79,36,78],
   [-4,-36,-78],
   [-80,1],
   [-80,39],
   [80,-1,-39],
   [-81,3],
   [-81,37],
   [81,-3,-37],
   [-80,2,81],
   [-80,40,81],
   [-2,-40,-81],
   [-81,4,80]]

private def chunk10 : List (List Int) :=
  [[-81,38,80],
   [-4,-38,-80],
   [-82,1],
   [-82,41],
   [82,-1,-41],
   [-83,3],
   [-83,39],
   [83,-3,-39],
   [-82,2,83],
   [-82,42,83],
   [-2,-42,-83],
   [-83,4,82],
   [-83,40,82],
   [-4,-40,-82],
   [-84,1],
   [-84,43],
   [84,-1,-43],
   [-85,3],
   [-85,41],
   [85,-3,-41],
   [-84,2,85],
   [-84,44,85],
   [-2,-44,-85],
   [-85,4,84]]

private def chunk11 : List (List Int) :=
  [[-85,42,84],
   [-4,-42,-84],
   [-86,3],
   [-86,43],
   [86,-3,-43],
   [-86,4],
   [-86,44]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-2] := hm 1 3 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-4] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,46] := hm 1 8 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h5 hm _s0 v0

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h24 hm _s0 v0

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h28 hm v0 _s0

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h31 hm v0 _s0

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 44 := fun arg => h276 hm arg
  have _s1 : ¬p 45 := fun arg => h277 hm arg
  exact h33 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h278 hm)

theorem decoded : (numeric data).relabel (decode 1 19) = specification 1 19 [] := by rfl

theorem covered : (specification 1 19 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 19) unsat

#print axioms covered

end Green28R06.Pair01x19

