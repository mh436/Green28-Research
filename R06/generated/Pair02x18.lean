import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x18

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
   [-42,41],
   [-44,43]]

private def chunk1 : List (List Int) :=
  [[8],
   [44],
   [-45,1],
   [-45,-2],
   [45,-1,2],
   [-46,3],
   [-46,-4],
   [46,-3,4],
   [-47,5],
   [-47,-6],
   [47,-5,6],
   [45,46,47],
   [-48,1],
   [-48,7],
   [48,-1,-7],
   [-48,2],
   [-48,8],
   [-49,1],
   [-49,9],
   [49,-1,-9],
   [-50,3],
   [-50,7],
   [50,-3,-7],
   [-49,2,50]]

private def chunk2 : List (List Int) :=
  [[-49,10,50],
   [-2,-10,-50],
   [-50,4,49],
   [-50,8,49],
   [-4,-8,-49],
   [-51,1],
   [-51,11],
   [51,-1,-11],
   [-52,3],
   [-52,9],
   [52,-3,-9],
   [-53,5],
   [-53,7],
   [53,-5,-7],
   [-51,2,52,53],
   [-51,12,52,53],
   [-2,-12,-52],
   [-2,-12,-53],
   [-52,4,51,53],
   [-52,10,51,53],
   [-4,-10,-51],
   [-4,-10,-53],
   [-53,6,51,52],
   [-53,8,51,52]]

private def chunk3 : List (List Int) :=
  [[-6,-8,-51],
   [-6,-8,-52],
   [-54,1],
   [-54,13],
   [54,-1,-13],
   [-55,3],
   [-55,11],
   [55,-3,-11],
   [-56,5],
   [-56,9],
   [56,-5,-9],
   [-54,2,55,56],
   [-54,14,55,56],
   [-2,-14,-55],
   [-2,-14,-56],
   [-55,4,54,56],
   [-55,12,54,56],
   [-4,-12,-54],
   [-4,-12,-56],
   [-56,6,54,55],
   [-56,10,54,55],
   [-6,-10,-54],
   [-6,-10,-55],
   [-57,1]]

private def chunk4 : List (List Int) :=
  [[-57,15],
   [57,-1,-15],
   [-58,3],
   [-58,13],
   [58,-3,-13],
   [-59,5],
   [-59,11],
   [59,-5,-11],
   [-57,2,58,59],
   [-57,16,58,59],
   [-2,-16,-58],
   [-2,-16,-59],
   [-58,4,57,59],
   [-58,14,57,59],
   [-4,-14,-57],
   [-4,-14,-59],
   [-59,6,57,58],
   [-59,12,57,58],
   [-6,-12,-57],
   [-6,-12,-58],
   [-60,1],
   [-60,17],
   [60,-1,-17],
   [-61,3]]

private def chunk5 : List (List Int) :=
  [[-61,15],
   [61,-3,-15],
   [-62,5],
   [-62,13],
   [62,-5,-13],
   [-60,2,61,62],
   [-60,18,61,62],
   [-2,-18,-61],
   [-2,-18,-62],
   [-61,4,60,62],
   [-61,16,60,62],
   [-4,-16,-60],
   [-4,-16,-62],
   [-62,6,60,61],
   [-62,14,60,61],
   [-6,-14,-60],
   [-6,-14,-61],
   [-63,1],
   [-63,19],
   [63,-1,-19],
   [-64,3],
   [-64,17],
   [64,-3,-17],
   [-65,5]]

private def chunk6 : List (List Int) :=
  [[-65,15],
   [65,-5,-15],
   [-63,2,64,65],
   [-63,20,64,65],
   [-2,-20,-64],
   [-2,-20,-65],
   [-64,4,63,65],
   [-64,18,63,65],
   [-4,-18,-63],
   [-4,-18,-65],
   [-65,6,63,64],
   [-65,16,63,64],
   [-6,-16,-63],
   [-6,-16,-64],
   [-66,1],
   [-66,21],
   [66,-1,-21],
   [-67,3],
   [-67,19],
   [67,-3,-19],
   [-68,5],
   [-68,17],
   [68,-5,-17],
   [-66,2,67,68]]

private def chunk7 : List (List Int) :=
  [[-66,22,67,68],
   [-2,-22,-67],
   [-2,-22,-68],
   [-67,4,66,68],
   [-67,20,66,68],
   [-4,-20,-66],
   [-4,-20,-68],
   [-68,6,66,67],
   [-68,18,66,67],
   [-6,-18,-66],
   [-6,-18,-67],
   [-69,1],
   [-69,23],
   [69,-1,-23],
   [-70,3],
   [-70,21],
   [70,-3,-21],
   [-71,5],
   [-71,19],
   [71,-5,-19],
   [-69,2,70,71],
   [-69,24,70,71],
   [-2,-24,-70],
   [-2,-24,-71]]

private def chunk8 : List (List Int) :=
  [[-70,4,69,71],
   [-70,22,69,71],
   [-4,-22,-69],
   [-4,-22,-71],
   [-71,6,69,70],
   [-71,20,69,70],
   [-6,-20,-69],
   [-6,-20,-70],
   [-72,1],
   [-72,25],
   [72,-1,-25],
   [-73,3],
   [-73,23],
   [73,-3,-23],
   [-74,5],
   [-74,21],
   [74,-5,-21],
   [-72,2,73,74],
   [-72,26,73,74],
   [-2,-26,-73],
   [-2,-26,-74],
   [-73,4,72,74],
   [-73,24,72,74],
   [-4,-24,-72]]

private def chunk9 : List (List Int) :=
  [[-4,-24,-74],
   [-74,6,72,73],
   [-74,22,72,73],
   [-6,-22,-72],
   [-6,-22,-73],
   [-75,1],
   [-75,27],
   [75,-1,-27],
   [-76,3],
   [-76,25],
   [76,-3,-25],
   [-77,5],
   [-77,23],
   [77,-5,-23],
   [-75,2,76,77],
   [-75,28,76,77],
   [-2,-28,-76],
   [-2,-28,-77],
   [-76,4,75,77],
   [-76,26,75,77],
   [-4,-26,-75],
   [-4,-26,-77],
   [-77,6,75,76],
   [-77,24,75,76]]

private def chunk10 : List (List Int) :=
  [[-6,-24,-75],
   [-6,-24,-76],
   [-78,1],
   [-78,29],
   [78,-1,-29],
   [-79,3],
   [-79,27],
   [79,-3,-27],
   [-80,5],
   [-80,25],
   [80,-5,-25],
   [-78,2,79,80],
   [-78,30,79,80],
   [-2,-30,-79],
   [-2,-30,-80],
   [-79,4,78,80],
   [-79,28,78,80],
   [-4,-28,-78],
   [-4,-28,-80],
   [-80,6,78,79],
   [-80,26,78,79],
   [-6,-26,-78],
   [-6,-26,-79],
   [-81,1]]

private def chunk11 : List (List Int) :=
  [[-81,31],
   [81,-1,-31],
   [-82,3],
   [-82,29],
   [82,-3,-29],
   [-83,5],
   [-83,27],
   [83,-5,-27],
   [-81,2,82,83],
   [-81,32,82,83],
   [-2,-32,-82],
   [-2,-32,-83],
   [-82,4,81,83],
   [-82,30,81,83],
   [-4,-30,-81],
   [-4,-30,-83],
   [-83,6,81,82],
   [-83,28,81,82],
   [-6,-28,-81],
   [-6,-28,-82],
   [-84,1],
   [-84,33],
   [84,-1,-33],
   [-85,3]]

private def chunk12 : List (List Int) :=
  [[-85,31],
   [85,-3,-31],
   [-86,5],
   [-86,29],
   [86,-5,-29],
   [-84,2,85,86],
   [-84,34,85,86],
   [-2,-34,-85],
   [-2,-34,-86],
   [-85,4,84,86],
   [-85,32,84,86],
   [-4,-32,-84],
   [-4,-32,-86],
   [-86,6,84,85],
   [-86,30,84,85],
   [-6,-30,-84],
   [-6,-30,-85],
   [-87,1],
   [-87,35],
   [87,-1,-35],
   [-88,3],
   [-88,33],
   [88,-3,-33],
   [-89,5]]

private def chunk13 : List (List Int) :=
  [[-89,31],
   [89,-5,-31],
   [-87,2,88,89],
   [-87,36,88,89],
   [-2,-36,-88],
   [-2,-36,-89],
   [-88,4,87,89],
   [-88,34,87,89],
   [-4,-34,-87],
   [-4,-34,-89],
   [-89,6,87,88],
   [-89,32,87,88],
   [-6,-32,-87],
   [-6,-32,-88],
   [-90,1],
   [-90,37],
   [90,-1,-37],
   [-91,3],
   [-91,35],
   [91,-3,-35],
   [-92,5],
   [-92,33],
   [92,-5,-33],
   [-90,2,91,92]]

private def chunk14 : List (List Int) :=
  [[-90,38,91,92],
   [-2,-38,-91],
   [-2,-38,-92],
   [-91,4,90,92],
   [-91,36,90,92],
   [-4,-36,-90],
   [-4,-36,-92],
   [-92,6,90,91],
   [-92,34,90,91],
   [-6,-34,-90],
   [-6,-34,-91],
   [-93,1],
   [-93,39],
   [93,-1,-39],
   [-94,3],
   [-94,37],
   [94,-3,-37],
   [-95,5],
   [-95,35],
   [95,-5,-35],
   [-93,2,94,95],
   [-93,40,94,95],
   [-2,-40,-94],
   [-2,-40,-95]]

private def chunk15 : List (List Int) :=
  [[-94,4,93,95],
   [-94,38,93,95],
   [-4,-38,-93],
   [-4,-38,-95],
   [-95,6,93,94],
   [-95,36,93,94],
   [-6,-36,-93],
   [-6,-36,-94],
   [-96,1],
   [-96,41],
   [96,-1,-41],
   [-97,3],
   [-97,39],
   [97,-3,-39],
   [-98,5],
   [-98,37],
   [98,-5,-37],
   [-96,2,97,98],
   [-96,42,97,98],
   [-2,-42,-97],
   [-2,-42,-98],
   [-97,4,96,98],
   [-97,40,96,98],
   [-4,-40,-96]]

private def chunk16 : List (List Int) :=
  [[-4,-40,-98],
   [-98,6,96,97],
   [-98,38,96,97],
   [-6,-38,-96],
   [-6,-38,-97],
   [-99,1],
   [-99,43],
   [99,-1,-43],
   [-100,3],
   [-100,41],
   [100,-3,-41],
   [-101,5],
   [-101,39],
   [101,-5,-39],
   [-99,2,100,101],
   [-99,44,100,101],
   [-2,-44,-100],
   [-2,-44,-101],
   [-100,4,99,101],
   [-100,42,99,101],
   [-4,-42,-99],
   [-4,-42,-101],
   [-101,6,99,100],
   [-101,40,99,100]]

private def chunk17 : List (List Int) :=
  [[-6,-40,-99],
   [-6,-40,-100],
   [-102,3],
   [-102,43],
   [102,-3,-43],
   [-103,5],
   [-103,41],
   [103,-5,-41],
   [-102,4,103],
   [-102,44,103],
   [-4,-44,-103],
   [-103,6,102],
   [-103,42,102],
   [-6,-42,-102],
   [-104,5],
   [-104,43],
   [104,-5,-43],
   [-104,6],
   [-104,44]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-2] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-4] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-6] := hm 1 9 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,46,47] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-7] := hm 1 14 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,9] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-9] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-7] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-50] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49] := hm 2 2 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-11] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-9] := hm 2 10 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5,-7] := hm 2 13 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-52] := hm 2 16 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-51] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-52] := hm 3 1 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h6 hm _s0 v0

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h24 hm _s0 v0

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h28 hm v0 _s0

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h34 hm v0 _s0

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : ¬p 44 := fun arg => h432 hm arg
  have _s1 : ¬p 46 := fun arg => h433 hm arg
  exact h36 hm _s0 v0 _s1

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h434 hm arg)
  exact h30 hm _s0 v0

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h434 hm arg)
  exact h31 hm _s0 v0

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h428 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h430 hm arg)
  exact h39 hm v0 _s0 _s1

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h428 hm arg)
  exact h44 hm v0 _s0 v1

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h435 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h430 hm arg)
  exact h47 hm v0 _s0 _s1

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h439 hm arg)
  exact h50 hm _s0 v0 _s1

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h439 hm arg)
  have _s1 : ¬p 3 := fun arg => h436 hm arg
  exact h51 hm _s0 _s1 v0

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h441 hm arg)
  exact h43 hm _s0 v0

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h428 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h435 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h442 hm arg)
  exact h59 hm v0 _s0 _s1

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h429 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h430 hm arg)
  exact h62 hm v0 _s0 _s1

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 51 := Classical.byContradiction (fun arg => h444 hm arg)
  exact h65 hm _s0 v0 _s1

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h73 hm _s0 _s1 v0

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 50 := fun arg => h447 hm arg
  exact h443 hm _s0 v0

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h25 hm arg)
  have _s2 : p 51 := Classical.byContradiction (fun arg => h444 hm arg)
  exact h74 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h449 hm)

theorem decoded : (numeric data).relabel (decode 2 18) = specification 2 18 [] := by rfl

theorem covered : (specification 2 18 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 18) unsat

#print axioms covered

end Green28R06.Pair02x18

