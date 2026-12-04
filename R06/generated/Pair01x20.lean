import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x20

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
  [[-46,45],
   [6],
   [46],
   [-47,1],
   [-47,-2],
   [47,-1,2],
   [-48,3],
   [-48,-4],
   [48,-3,4],
   [47,48],
   [-49,1],
   [-49,5],
   [49,-1,-5],
   [-49,2],
   [-49,6],
   [-50,1],
   [-50,7],
   [50,-1,-7],
   [-51,3],
   [-51,5],
   [51,-3,-5],
   [-50,2,51],
   [-50,8,51],
   [-2,-8,-51]]

private def chunk2 : List (List Int) :=
  [[-51,4,50],
   [-51,6,50],
   [-4,-6,-50],
   [-52,1],
   [-52,9],
   [52,-1,-9],
   [-53,3],
   [-53,7],
   [53,-3,-7],
   [-52,2,53],
   [-52,10,53],
   [-2,-10,-53],
   [-53,4,52],
   [-53,8,52],
   [-4,-8,-52],
   [-54,1],
   [-54,11],
   [54,-1,-11],
   [-55,3],
   [-55,9],
   [55,-3,-9],
   [-54,2,55],
   [-54,12,55],
   [-2,-12,-55]]

private def chunk3 : List (List Int) :=
  [[-55,4,54],
   [-55,10,54],
   [-4,-10,-54],
   [-56,1],
   [-56,13],
   [56,-1,-13],
   [-57,3],
   [-57,11],
   [57,-3,-11],
   [-56,2,57],
   [-56,14,57],
   [-2,-14,-57],
   [-57,4,56],
   [-57,12,56],
   [-4,-12,-56],
   [-58,1],
   [-58,15],
   [58,-1,-15],
   [-59,3],
   [-59,13],
   [59,-3,-13],
   [-58,2,59],
   [-58,16,59],
   [-2,-16,-59]]

private def chunk4 : List (List Int) :=
  [[-59,4,58],
   [-59,14,58],
   [-4,-14,-58],
   [-60,1],
   [-60,17],
   [60,-1,-17],
   [-61,3],
   [-61,15],
   [61,-3,-15],
   [-60,2,61],
   [-60,18,61],
   [-2,-18,-61],
   [-61,4,60],
   [-61,16,60],
   [-4,-16,-60],
   [-62,1],
   [-62,19],
   [62,-1,-19],
   [-63,3],
   [-63,17],
   [63,-3,-17],
   [-62,2,63],
   [-62,20,63],
   [-2,-20,-63]]

private def chunk5 : List (List Int) :=
  [[-63,4,62],
   [-63,18,62],
   [-4,-18,-62],
   [-64,1],
   [-64,21],
   [64,-1,-21],
   [-65,3],
   [-65,19],
   [65,-3,-19],
   [-64,2,65],
   [-64,22,65],
   [-2,-22,-65],
   [-65,4,64],
   [-65,20,64],
   [-4,-20,-64],
   [-66,1],
   [-66,23],
   [66,-1,-23],
   [-67,3],
   [-67,21],
   [67,-3,-21],
   [-66,2,67],
   [-66,24,67],
   [-2,-24,-67]]

private def chunk6 : List (List Int) :=
  [[-67,4,66],
   [-67,22,66],
   [-4,-22,-66],
   [-68,1],
   [-68,25],
   [68,-1,-25],
   [-69,3],
   [-69,23],
   [69,-3,-23],
   [-68,2,69],
   [-68,26,69],
   [-2,-26,-69],
   [-69,4,68],
   [-69,24,68],
   [-4,-24,-68],
   [-70,1],
   [-70,27],
   [70,-1,-27],
   [-71,3],
   [-71,25],
   [71,-3,-25],
   [-70,2,71],
   [-70,28,71],
   [-2,-28,-71]]

private def chunk7 : List (List Int) :=
  [[-71,4,70],
   [-71,26,70],
   [-4,-26,-70],
   [-72,1],
   [-72,29],
   [72,-1,-29],
   [-73,3],
   [-73,27],
   [73,-3,-27],
   [-72,2,73],
   [-72,30,73],
   [-2,-30,-73],
   [-73,4,72],
   [-73,28,72],
   [-4,-28,-72],
   [-74,1],
   [-74,31],
   [74,-1,-31],
   [-75,3],
   [-75,29],
   [75,-3,-29],
   [-74,2,75],
   [-74,32,75],
   [-2,-32,-75]]

private def chunk8 : List (List Int) :=
  [[-75,4,74],
   [-75,30,74],
   [-4,-30,-74],
   [-76,1],
   [-76,33],
   [76,-1,-33],
   [-77,3],
   [-77,31],
   [77,-3,-31],
   [-76,2,77],
   [-76,34,77],
   [-2,-34,-77],
   [-77,4,76],
   [-77,32,76],
   [-4,-32,-76],
   [-78,1],
   [-78,35],
   [78,-1,-35],
   [-79,3],
   [-79,33],
   [79,-3,-33],
   [-78,2,79],
   [-78,36,79],
   [-2,-36,-79]]

private def chunk9 : List (List Int) :=
  [[-79,4,78],
   [-79,34,78],
   [-4,-34,-78],
   [-80,1],
   [-80,37],
   [80,-1,-37],
   [-81,3],
   [-81,35],
   [81,-3,-35],
   [-80,2,81],
   [-80,38,81],
   [-2,-38,-81],
   [-81,4,80],
   [-81,36,80],
   [-4,-36,-80],
   [-82,1],
   [-82,39],
   [82,-1,-39],
   [-83,3],
   [-83,37],
   [83,-3,-37],
   [-82,2,83],
   [-82,40,83],
   [-2,-40,-83]]

private def chunk10 : List (List Int) :=
  [[-83,4,82],
   [-83,38,82],
   [-4,-38,-82],
   [-84,1],
   [-84,41],
   [84,-1,-41],
   [-85,3],
   [-85,39],
   [85,-3,-39],
   [-84,2,85],
   [-84,42,85],
   [-2,-42,-85],
   [-85,4,84],
   [-85,40,84],
   [-4,-40,-84],
   [-86,1],
   [-86,43],
   [86,-1,-43],
   [-87,3],
   [-87,41],
   [87,-3,-41],
   [-86,2,87],
   [-86,44,87],
   [-2,-44,-87]]

private def chunk11 : List (List Int) :=
  [[-87,4,86],
   [-87,42,86],
   [-4,-42,-86],
   [-88,1],
   [-88,45],
   [88,-1,-45],
   [-89,3],
   [-89,43],
   [89,-3,-43],
   [-88,2,89],
   [-88,46,89],
   [-2,-46,-89],
   [-89,4,88],
   [-89,44,88],
   [-4,-44,-88],
   [-90,3],
   [-90,45],
   [90,-3,-45],
   [-90,4],
   [-90,46]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,45] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-2] := hm 1 4 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-4] := hm 1 7 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,48] := hm 1 9 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h5 hm _s0 v0

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h25 hm _s0 v0

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h29 hm v0 _s0

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h32 hm v0 _s0

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 46 := fun arg => h289 hm arg
  have _s1 : ¬p 47 := fun arg => h290 hm arg
  exact h34 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h291 hm)

theorem decoded : (numeric data).relabel (decode 1 20) = specification 1 20 [] := by rfl

theorem covered : (specification 1 20 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 20) unsat

#print axioms covered

end Green28R06.Pair01x20

