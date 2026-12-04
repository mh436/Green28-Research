import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x16

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [2],
   [6],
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
   [8],
   [40]]

private def chunk1 : List (List Int) :=
  [[-41,1],
   [-41,-2],
   [41,-1,2],
   [-42,3],
   [-42,-4],
   [42,-3,4],
   [-43,5],
   [-43,-6],
   [43,-5,6],
   [41,42,43],
   [-44,1],
   [-44,7],
   [44,-1,-7],
   [-44,2],
   [-44,8],
   [-45,1],
   [-45,9],
   [45,-1,-9],
   [-46,3],
   [-46,7],
   [46,-3,-7],
   [-45,2,46],
   [-45,10,46],
   [-2,-10,-46]]

private def chunk2 : List (List Int) :=
  [[-46,4,45],
   [-46,8,45],
   [-4,-8,-45],
   [-47,1],
   [-47,11],
   [47,-1,-11],
   [-48,3],
   [-48,9],
   [48,-3,-9],
   [-49,5],
   [-49,7],
   [49,-5,-7],
   [-47,2,48,49],
   [-47,12,48,49],
   [-2,-12,-48],
   [-2,-12,-49],
   [-48,4,47,49],
   [-48,10,47,49],
   [-4,-10,-47],
   [-4,-10,-49],
   [-49,6,47,48],
   [-49,8,47,48],
   [-6,-8,-47],
   [-6,-8,-48]]

private def chunk3 : List (List Int) :=
  [[-50,1],
   [-50,13],
   [50,-1,-13],
   [-51,3],
   [-51,11],
   [51,-3,-11],
   [-52,5],
   [-52,9],
   [52,-5,-9],
   [-50,2,51,52],
   [-50,14,51,52],
   [-2,-14,-51],
   [-2,-14,-52],
   [-51,4,50,52],
   [-51,12,50,52],
   [-4,-12,-50],
   [-4,-12,-52],
   [-52,6,50,51],
   [-52,10,50,51],
   [-6,-10,-50],
   [-6,-10,-51],
   [-53,1],
   [-53,15],
   [53,-1,-15]]

private def chunk4 : List (List Int) :=
  [[-54,3],
   [-54,13],
   [54,-3,-13],
   [-55,5],
   [-55,11],
   [55,-5,-11],
   [-53,2,54,55],
   [-53,16,54,55],
   [-2,-16,-54],
   [-2,-16,-55],
   [-54,4,53,55],
   [-54,14,53,55],
   [-4,-14,-53],
   [-4,-14,-55],
   [-55,6,53,54],
   [-55,12,53,54],
   [-6,-12,-53],
   [-6,-12,-54],
   [-56,1],
   [-56,17],
   [56,-1,-17],
   [-57,3],
   [-57,15],
   [57,-3,-15]]

private def chunk5 : List (List Int) :=
  [[-58,5],
   [-58,13],
   [58,-5,-13],
   [-56,2,57,58],
   [-56,18,57,58],
   [-2,-18,-57],
   [-2,-18,-58],
   [-57,4,56,58],
   [-57,16,56,58],
   [-4,-16,-56],
   [-4,-16,-58],
   [-58,6,56,57],
   [-58,14,56,57],
   [-6,-14,-56],
   [-6,-14,-57],
   [-59,1],
   [-59,19],
   [59,-1,-19],
   [-60,3],
   [-60,17],
   [60,-3,-17],
   [-61,5],
   [-61,15],
   [61,-5,-15]]

private def chunk6 : List (List Int) :=
  [[-59,2,60,61],
   [-59,20,60,61],
   [-2,-20,-60],
   [-2,-20,-61],
   [-60,4,59,61],
   [-60,18,59,61],
   [-4,-18,-59],
   [-4,-18,-61],
   [-61,6,59,60],
   [-61,16,59,60],
   [-6,-16,-59],
   [-6,-16,-60],
   [-62,1],
   [-62,21],
   [62,-1,-21],
   [-63,3],
   [-63,19],
   [63,-3,-19],
   [-64,5],
   [-64,17],
   [64,-5,-17],
   [-62,2,63,64],
   [-62,22,63,64],
   [-2,-22,-63]]

private def chunk7 : List (List Int) :=
  [[-2,-22,-64],
   [-63,4,62,64],
   [-63,20,62,64],
   [-4,-20,-62],
   [-4,-20,-64],
   [-64,6,62,63],
   [-64,18,62,63],
   [-6,-18,-62],
   [-6,-18,-63],
   [-65,1],
   [-65,23],
   [65,-1,-23],
   [-66,3],
   [-66,21],
   [66,-3,-21],
   [-67,5],
   [-67,19],
   [67,-5,-19],
   [-65,2,66,67],
   [-65,24,66,67],
   [-2,-24,-66],
   [-2,-24,-67],
   [-66,4,65,67],
   [-66,22,65,67]]

private def chunk8 : List (List Int) :=
  [[-4,-22,-65],
   [-4,-22,-67],
   [-67,6,65,66],
   [-67,20,65,66],
   [-6,-20,-65],
   [-6,-20,-66],
   [-68,1],
   [-68,25],
   [68,-1,-25],
   [-69,3],
   [-69,23],
   [69,-3,-23],
   [-70,5],
   [-70,21],
   [70,-5,-21],
   [-68,2,69,70],
   [-68,26,69,70],
   [-2,-26,-69],
   [-2,-26,-70],
   [-69,4,68,70],
   [-69,24,68,70],
   [-4,-24,-68],
   [-4,-24,-70],
   [-70,6,68,69]]

private def chunk9 : List (List Int) :=
  [[-70,22,68,69],
   [-6,-22,-68],
   [-6,-22,-69],
   [-71,1],
   [-71,27],
   [71,-1,-27],
   [-72,3],
   [-72,25],
   [72,-3,-25],
   [-73,5],
   [-73,23],
   [73,-5,-23],
   [-71,2,72,73],
   [-71,28,72,73],
   [-2,-28,-72],
   [-2,-28,-73],
   [-72,4,71,73],
   [-72,26,71,73],
   [-4,-26,-71],
   [-4,-26,-73],
   [-73,6,71,72],
   [-73,24,71,72],
   [-6,-24,-71],
   [-6,-24,-72]]

private def chunk10 : List (List Int) :=
  [[-74,1],
   [-74,29],
   [74,-1,-29],
   [-75,3],
   [-75,27],
   [75,-3,-27],
   [-76,5],
   [-76,25],
   [76,-5,-25],
   [-74,2,75,76],
   [-74,30,75,76],
   [-2,-30,-75],
   [-2,-30,-76],
   [-75,4,74,76],
   [-75,28,74,76],
   [-4,-28,-74],
   [-4,-28,-76],
   [-76,6,74,75],
   [-76,26,74,75],
   [-6,-26,-74],
   [-6,-26,-75],
   [-77,1],
   [-77,31],
   [77,-1,-31]]

private def chunk11 : List (List Int) :=
  [[-78,3],
   [-78,29],
   [78,-3,-29],
   [-79,5],
   [-79,27],
   [79,-5,-27],
   [-77,2,78,79],
   [-77,32,78,79],
   [-2,-32,-78],
   [-2,-32,-79],
   [-78,4,77,79],
   [-78,30,77,79],
   [-4,-30,-77],
   [-4,-30,-79],
   [-79,6,77,78],
   [-79,28,77,78],
   [-6,-28,-77],
   [-6,-28,-78],
   [-80,1],
   [-80,33],
   [80,-1,-33],
   [-81,3],
   [-81,31],
   [81,-3,-31]]

private def chunk12 : List (List Int) :=
  [[-82,5],
   [-82,29],
   [82,-5,-29],
   [-80,2,81,82],
   [-80,34,81,82],
   [-2,-34,-81],
   [-2,-34,-82],
   [-81,4,80,82],
   [-81,32,80,82],
   [-4,-32,-80],
   [-4,-32,-82],
   [-82,6,80,81],
   [-82,30,80,81],
   [-6,-30,-80],
   [-6,-30,-81],
   [-83,1],
   [-83,35],
   [83,-1,-35],
   [-84,3],
   [-84,33],
   [84,-3,-33],
   [-85,5],
   [-85,31],
   [85,-5,-31]]

private def chunk13 : List (List Int) :=
  [[-83,2,84,85],
   [-83,36,84,85],
   [-2,-36,-84],
   [-2,-36,-85],
   [-84,4,83,85],
   [-84,34,83,85],
   [-4,-34,-83],
   [-4,-34,-85],
   [-85,6,83,84],
   [-85,32,83,84],
   [-6,-32,-83],
   [-6,-32,-84],
   [-86,1],
   [-86,37],
   [86,-1,-37],
   [-87,3],
   [-87,35],
   [87,-3,-35],
   [-88,5],
   [-88,33],
   [88,-5,-33],
   [-86,2,87,88],
   [-86,38,87,88],
   [-2,-38,-87]]

private def chunk14 : List (List Int) :=
  [[-2,-38,-88],
   [-87,4,86,88],
   [-87,36,86,88],
   [-4,-36,-86],
   [-4,-36,-88],
   [-88,6,86,87],
   [-88,34,86,87],
   [-6,-34,-86],
   [-6,-34,-87],
   [-89,1],
   [-89,39],
   [89,-1,-39],
   [-90,3],
   [-90,37],
   [90,-3,-37],
   [-91,5],
   [-91,35],
   [91,-5,-35],
   [-89,2,90,91],
   [-89,40,90,91],
   [-2,-40,-90],
   [-2,-40,-91],
   [-90,4,89,91],
   [-90,38,89,91]]

private def chunk15 : List (List Int) :=
  [[-4,-38,-89],
   [-4,-38,-91],
   [-91,6,89,90],
   [-91,36,89,90],
   [-6,-36,-89],
   [-6,-36,-90],
   [-92,3],
   [-92,39],
   [92,-3,-39],
   [-93,5],
   [-93,37],
   [93,-5,-37],
   [-92,4,93],
   [-92,40,93],
   [-4,-40,-93],
   [-93,6,92],
   [-93,38,92],
   [-6,-38,-92],
   [-94,5],
   [-94,39],
   [94,-5,-39],
   [-94,6],
   [-94,40]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-2] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,3] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-4] := hm 1 4 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-6] := hm 1 7 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,43] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-7] := hm 1 12 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,9] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-9] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,-7] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-46] := hm 1 23 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,4,45] := hm 2 0 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-11] := hm 2 5 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-9] := hm 2 8 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-5,-7] := hm 2 11 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-48] := hm 2 14 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-47] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-48] := hm 2 23 _ rfl

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h6 hm _s0 v0

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h22 hm _s0 v0

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h26 hm v0 _s0

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h32 hm v0 _s0

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h388 hm arg
  have _s1 : ¬p 42 := fun arg => h389 hm arg
  exact h34 hm _s0 v0 _s1

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h390 hm arg)
  exact h28 hm _s0 v0

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h390 hm arg)
  exact h29 hm _s0 v0

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h384 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h386 hm arg)
  exact h37 hm v0 _s0 _s1

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h384 hm arg)
  exact h42 hm v0 _s0 v1

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h391 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h386 hm arg)
  exact h45 hm v0 _s0 _s1

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h395 hm arg)
  exact h48 hm _s0 v0 _s1

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h395 hm arg)
  have _s1 : ¬p 3 := fun arg => h392 hm arg
  exact h49 hm _s0 _s1 v0

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h397 hm arg)
  exact h41 hm _s0 v0

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h384 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h391 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h57 hm v0 _s0 _s1

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h385 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h386 hm arg)
  exact h60 hm v0 _s0 _s1

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 47 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h63 hm _s0 v0 _s1

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h71 hm _s0 _s1 v0

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h403 hm arg
  exact h399 hm _s0 v0

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h23 hm arg)
  have _s2 : p 47 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h72 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h405 hm)

theorem decoded : (numeric data).relabel (decode 2 16) = specification 2 16 [] := by rfl

theorem covered : (specification 2 16 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 16) unsat

#print axioms covered

end Green28R06.Pair02x16

