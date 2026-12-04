import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x15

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
   [8],
   [38],
   [-39,1]]

private def chunk1 : List (List Int) :=
  [[-39,-2],
   [39,-1,2],
   [-40,3],
   [-40,-4],
   [40,-3,4],
   [-41,5],
   [-41,-6],
   [41,-5,6],
   [39,40,41],
   [-42,1],
   [-42,7],
   [42,-1,-7],
   [-42,2],
   [-42,8],
   [-43,1],
   [-43,9],
   [43,-1,-9],
   [-44,3],
   [-44,7],
   [44,-3,-7],
   [-43,2,44],
   [-43,10,44],
   [-2,-10,-44],
   [-44,4,43]]

private def chunk2 : List (List Int) :=
  [[-44,8,43],
   [-4,-8,-43],
   [-45,1],
   [-45,11],
   [45,-1,-11],
   [-46,3],
   [-46,9],
   [46,-3,-9],
   [-47,5],
   [-47,7],
   [47,-5,-7],
   [-45,2,46,47],
   [-45,12,46,47],
   [-2,-12,-46],
   [-2,-12,-47],
   [-46,4,45,47],
   [-46,10,45,47],
   [-4,-10,-45],
   [-4,-10,-47],
   [-47,6,45,46],
   [-47,8,45,46],
   [-6,-8,-45],
   [-6,-8,-46],
   [-48,1]]

private def chunk3 : List (List Int) :=
  [[-48,13],
   [48,-1,-13],
   [-49,3],
   [-49,11],
   [49,-3,-11],
   [-50,5],
   [-50,9],
   [50,-5,-9],
   [-48,2,49,50],
   [-48,14,49,50],
   [-2,-14,-49],
   [-2,-14,-50],
   [-49,4,48,50],
   [-49,12,48,50],
   [-4,-12,-48],
   [-4,-12,-50],
   [-50,6,48,49],
   [-50,10,48,49],
   [-6,-10,-48],
   [-6,-10,-49],
   [-51,1],
   [-51,15],
   [51,-1,-15],
   [-52,3]]

private def chunk4 : List (List Int) :=
  [[-52,13],
   [52,-3,-13],
   [-53,5],
   [-53,11],
   [53,-5,-11],
   [-51,2,52,53],
   [-51,16,52,53],
   [-2,-16,-52],
   [-2,-16,-53],
   [-52,4,51,53],
   [-52,14,51,53],
   [-4,-14,-51],
   [-4,-14,-53],
   [-53,6,51,52],
   [-53,12,51,52],
   [-6,-12,-51],
   [-6,-12,-52],
   [-54,1],
   [-54,17],
   [54,-1,-17],
   [-55,3],
   [-55,15],
   [55,-3,-15],
   [-56,5]]

private def chunk5 : List (List Int) :=
  [[-56,13],
   [56,-5,-13],
   [-54,2,55,56],
   [-54,18,55,56],
   [-2,-18,-55],
   [-2,-18,-56],
   [-55,4,54,56],
   [-55,16,54,56],
   [-4,-16,-54],
   [-4,-16,-56],
   [-56,6,54,55],
   [-56,14,54,55],
   [-6,-14,-54],
   [-6,-14,-55],
   [-57,1],
   [-57,19],
   [57,-1,-19],
   [-58,3],
   [-58,17],
   [58,-3,-17],
   [-59,5],
   [-59,15],
   [59,-5,-15],
   [-57,2,58,59]]

private def chunk6 : List (List Int) :=
  [[-57,20,58,59],
   [-2,-20,-58],
   [-2,-20,-59],
   [-58,4,57,59],
   [-58,18,57,59],
   [-4,-18,-57],
   [-4,-18,-59],
   [-59,6,57,58],
   [-59,16,57,58],
   [-6,-16,-57],
   [-6,-16,-58],
   [-60,1],
   [-60,21],
   [60,-1,-21],
   [-61,3],
   [-61,19],
   [61,-3,-19],
   [-62,5],
   [-62,17],
   [62,-5,-17],
   [-60,2,61,62],
   [-60,22,61,62],
   [-2,-22,-61],
   [-2,-22,-62]]

private def chunk7 : List (List Int) :=
  [[-61,4,60,62],
   [-61,20,60,62],
   [-4,-20,-60],
   [-4,-20,-62],
   [-62,6,60,61],
   [-62,18,60,61],
   [-6,-18,-60],
   [-6,-18,-61],
   [-63,1],
   [-63,23],
   [63,-1,-23],
   [-64,3],
   [-64,21],
   [64,-3,-21],
   [-65,5],
   [-65,19],
   [65,-5,-19],
   [-63,2,64,65],
   [-63,24,64,65],
   [-2,-24,-64],
   [-2,-24,-65],
   [-64,4,63,65],
   [-64,22,63,65],
   [-4,-22,-63]]

private def chunk8 : List (List Int) :=
  [[-4,-22,-65],
   [-65,6,63,64],
   [-65,20,63,64],
   [-6,-20,-63],
   [-6,-20,-64],
   [-66,1],
   [-66,25],
   [66,-1,-25],
   [-67,3],
   [-67,23],
   [67,-3,-23],
   [-68,5],
   [-68,21],
   [68,-5,-21],
   [-66,2,67,68],
   [-66,26,67,68],
   [-2,-26,-67],
   [-2,-26,-68],
   [-67,4,66,68],
   [-67,24,66,68],
   [-4,-24,-66],
   [-4,-24,-68],
   [-68,6,66,67],
   [-68,22,66,67]]

private def chunk9 : List (List Int) :=
  [[-6,-22,-66],
   [-6,-22,-67],
   [-69,1],
   [-69,27],
   [69,-1,-27],
   [-70,3],
   [-70,25],
   [70,-3,-25],
   [-71,5],
   [-71,23],
   [71,-5,-23],
   [-69,2,70,71],
   [-69,28,70,71],
   [-2,-28,-70],
   [-2,-28,-71],
   [-70,4,69,71],
   [-70,26,69,71],
   [-4,-26,-69],
   [-4,-26,-71],
   [-71,6,69,70],
   [-71,24,69,70],
   [-6,-24,-69],
   [-6,-24,-70],
   [-72,1]]

private def chunk10 : List (List Int) :=
  [[-72,29],
   [72,-1,-29],
   [-73,3],
   [-73,27],
   [73,-3,-27],
   [-74,5],
   [-74,25],
   [74,-5,-25],
   [-72,2,73,74],
   [-72,30,73,74],
   [-2,-30,-73],
   [-2,-30,-74],
   [-73,4,72,74],
   [-73,28,72,74],
   [-4,-28,-72],
   [-4,-28,-74],
   [-74,6,72,73],
   [-74,26,72,73],
   [-6,-26,-72],
   [-6,-26,-73],
   [-75,1],
   [-75,31],
   [75,-1,-31],
   [-76,3]]

private def chunk11 : List (List Int) :=
  [[-76,29],
   [76,-3,-29],
   [-77,5],
   [-77,27],
   [77,-5,-27],
   [-75,2,76,77],
   [-75,32,76,77],
   [-2,-32,-76],
   [-2,-32,-77],
   [-76,4,75,77],
   [-76,30,75,77],
   [-4,-30,-75],
   [-4,-30,-77],
   [-77,6,75,76],
   [-77,28,75,76],
   [-6,-28,-75],
   [-6,-28,-76],
   [-78,1],
   [-78,33],
   [78,-1,-33],
   [-79,3],
   [-79,31],
   [79,-3,-31],
   [-80,5]]

private def chunk12 : List (List Int) :=
  [[-80,29],
   [80,-5,-29],
   [-78,2,79,80],
   [-78,34,79,80],
   [-2,-34,-79],
   [-2,-34,-80],
   [-79,4,78,80],
   [-79,32,78,80],
   [-4,-32,-78],
   [-4,-32,-80],
   [-80,6,78,79],
   [-80,30,78,79],
   [-6,-30,-78],
   [-6,-30,-79],
   [-81,1],
   [-81,35],
   [81,-1,-35],
   [-82,3],
   [-82,33],
   [82,-3,-33],
   [-83,5],
   [-83,31],
   [83,-5,-31],
   [-81,2,82,83]]

private def chunk13 : List (List Int) :=
  [[-81,36,82,83],
   [-2,-36,-82],
   [-2,-36,-83],
   [-82,4,81,83],
   [-82,34,81,83],
   [-4,-34,-81],
   [-4,-34,-83],
   [-83,6,81,82],
   [-83,32,81,82],
   [-6,-32,-81],
   [-6,-32,-82],
   [-84,1],
   [-84,37],
   [84,-1,-37],
   [-85,3],
   [-85,35],
   [85,-3,-35],
   [-86,5],
   [-86,33],
   [86,-5,-33],
   [-84,2,85,86],
   [-84,38,85,86],
   [-2,-38,-85],
   [-2,-38,-86]]

private def chunk14 : List (List Int) :=
  [[-85,4,84,86],
   [-85,36,84,86],
   [-4,-36,-84],
   [-4,-36,-86],
   [-86,6,84,85],
   [-86,34,84,85],
   [-6,-34,-84],
   [-6,-34,-85],
   [-87,3],
   [-87,37],
   [87,-3,-37],
   [-88,5],
   [-88,35],
   [88,-5,-35],
   [-87,4,88],
   [-87,38,88],
   [-4,-38,-88],
   [-88,6,87],
   [-88,36,87],
   [-6,-36,-87],
   [-89,5],
   [-89,37],
   [89,-5,-37],
   [-89,6]]

private def chunk15 : List (List Int) :=
  [[-89,38]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-2] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,3] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-4] := hm 1 3 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-6] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40,41] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-7] := hm 1 11 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,9] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-9] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3,-7] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-44] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,4,43] := hm 1 23 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-11] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,-9] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5,-7] := hm 2 10 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-46] := hm 2 13 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-45] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-46] := hm 2 22 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h6 hm _s0 v0

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h21 hm _s0 v0

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h25 hm v0 _s0

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h31 hm v0 _s0

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h366 hm arg
  have _s1 : ¬p 40 := fun arg => h367 hm arg
  exact h33 hm _s0 v0 _s1

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h368 hm arg)
  exact h27 hm _s0 v0

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h368 hm arg)
  exact h28 hm _s0 v0

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h362 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h364 hm arg)
  exact h36 hm v0 _s0 _s1

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h362 hm arg)
  exact h41 hm v0 _s0 v1

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h369 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h364 hm arg)
  exact h44 hm v0 _s0 _s1

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h373 hm arg)
  exact h47 hm _s0 v0 _s1

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h373 hm arg)
  have _s1 : ¬p 3 := fun arg => h370 hm arg
  exact h48 hm _s0 _s1 v0

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 42 := Classical.byContradiction (fun arg => h375 hm arg)
  exact h40 hm _s0 v0

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h362 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h369 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h376 hm arg)
  exact h56 hm v0 _s0 _s1

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h363 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h364 hm arg)
  exact h59 hm v0 _s0 _s1

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h378 hm arg)
  exact h62 hm _s0 v0 _s1

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h70 hm _s0 _s1 v0

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 44 := fun arg => h381 hm arg
  exact h377 hm _s0 v0

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h22 hm arg)
  have _s2 : p 45 := Classical.byContradiction (fun arg => h378 hm arg)
  exact h71 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h383 hm)

theorem decoded : (numeric data).relabel (decode 2 15) = specification 2 15 [] := by rfl

theorem covered : (specification 2 15 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 15) unsat

#print axioms covered

end Green28R06.Pair02x15

