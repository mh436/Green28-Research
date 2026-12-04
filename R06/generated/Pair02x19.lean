import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x19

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
  [[-46,45],
   [8],
   [46],
   [-47,1],
   [-47,-2],
   [47,-1,2],
   [-48,3],
   [-48,-4],
   [48,-3,4],
   [-49,5],
   [-49,-6],
   [49,-5,6],
   [47,48,49],
   [-50,1],
   [-50,7],
   [50,-1,-7],
   [-50,2],
   [-50,8],
   [-51,1],
   [-51,9],
   [51,-1,-9],
   [-52,3],
   [-52,7],
   [52,-3,-7]]

private def chunk2 : List (List Int) :=
  [[-51,2,52],
   [-51,10,52],
   [-2,-10,-52],
   [-52,4,51],
   [-52,8,51],
   [-4,-8,-51],
   [-53,1],
   [-53,11],
   [53,-1,-11],
   [-54,3],
   [-54,9],
   [54,-3,-9],
   [-55,5],
   [-55,7],
   [55,-5,-7],
   [-53,2,54,55],
   [-53,12,54,55],
   [-2,-12,-54],
   [-2,-12,-55],
   [-54,4,53,55],
   [-54,10,53,55],
   [-4,-10,-53],
   [-4,-10,-55],
   [-55,6,53,54]]

private def chunk3 : List (List Int) :=
  [[-55,8,53,54],
   [-6,-8,-53],
   [-6,-8,-54],
   [-56,1],
   [-56,13],
   [56,-1,-13],
   [-57,3],
   [-57,11],
   [57,-3,-11],
   [-58,5],
   [-58,9],
   [58,-5,-9],
   [-56,2,57,58],
   [-56,14,57,58],
   [-2,-14,-57],
   [-2,-14,-58],
   [-57,4,56,58],
   [-57,12,56,58],
   [-4,-12,-56],
   [-4,-12,-58],
   [-58,6,56,57],
   [-58,10,56,57],
   [-6,-10,-56],
   [-6,-10,-57]]

private def chunk4 : List (List Int) :=
  [[-59,1],
   [-59,15],
   [59,-1,-15],
   [-60,3],
   [-60,13],
   [60,-3,-13],
   [-61,5],
   [-61,11],
   [61,-5,-11],
   [-59,2,60,61],
   [-59,16,60,61],
   [-2,-16,-60],
   [-2,-16,-61],
   [-60,4,59,61],
   [-60,14,59,61],
   [-4,-14,-59],
   [-4,-14,-61],
   [-61,6,59,60],
   [-61,12,59,60],
   [-6,-12,-59],
   [-6,-12,-60],
   [-62,1],
   [-62,17],
   [62,-1,-17]]

private def chunk5 : List (List Int) :=
  [[-63,3],
   [-63,15],
   [63,-3,-15],
   [-64,5],
   [-64,13],
   [64,-5,-13],
   [-62,2,63,64],
   [-62,18,63,64],
   [-2,-18,-63],
   [-2,-18,-64],
   [-63,4,62,64],
   [-63,16,62,64],
   [-4,-16,-62],
   [-4,-16,-64],
   [-64,6,62,63],
   [-64,14,62,63],
   [-6,-14,-62],
   [-6,-14,-63],
   [-65,1],
   [-65,19],
   [65,-1,-19],
   [-66,3],
   [-66,17],
   [66,-3,-17]]

private def chunk6 : List (List Int) :=
  [[-67,5],
   [-67,15],
   [67,-5,-15],
   [-65,2,66,67],
   [-65,20,66,67],
   [-2,-20,-66],
   [-2,-20,-67],
   [-66,4,65,67],
   [-66,18,65,67],
   [-4,-18,-65],
   [-4,-18,-67],
   [-67,6,65,66],
   [-67,16,65,66],
   [-6,-16,-65],
   [-6,-16,-66],
   [-68,1],
   [-68,21],
   [68,-1,-21],
   [-69,3],
   [-69,19],
   [69,-3,-19],
   [-70,5],
   [-70,17],
   [70,-5,-17]]

private def chunk7 : List (List Int) :=
  [[-68,2,69,70],
   [-68,22,69,70],
   [-2,-22,-69],
   [-2,-22,-70],
   [-69,4,68,70],
   [-69,20,68,70],
   [-4,-20,-68],
   [-4,-20,-70],
   [-70,6,68,69],
   [-70,18,68,69],
   [-6,-18,-68],
   [-6,-18,-69],
   [-71,1],
   [-71,23],
   [71,-1,-23],
   [-72,3],
   [-72,21],
   [72,-3,-21],
   [-73,5],
   [-73,19],
   [73,-5,-19],
   [-71,2,72,73],
   [-71,24,72,73],
   [-2,-24,-72]]

private def chunk8 : List (List Int) :=
  [[-2,-24,-73],
   [-72,4,71,73],
   [-72,22,71,73],
   [-4,-22,-71],
   [-4,-22,-73],
   [-73,6,71,72],
   [-73,20,71,72],
   [-6,-20,-71],
   [-6,-20,-72],
   [-74,1],
   [-74,25],
   [74,-1,-25],
   [-75,3],
   [-75,23],
   [75,-3,-23],
   [-76,5],
   [-76,21],
   [76,-5,-21],
   [-74,2,75,76],
   [-74,26,75,76],
   [-2,-26,-75],
   [-2,-26,-76],
   [-75,4,74,76],
   [-75,24,74,76]]

private def chunk9 : List (List Int) :=
  [[-4,-24,-74],
   [-4,-24,-76],
   [-76,6,74,75],
   [-76,22,74,75],
   [-6,-22,-74],
   [-6,-22,-75],
   [-77,1],
   [-77,27],
   [77,-1,-27],
   [-78,3],
   [-78,25],
   [78,-3,-25],
   [-79,5],
   [-79,23],
   [79,-5,-23],
   [-77,2,78,79],
   [-77,28,78,79],
   [-2,-28,-78],
   [-2,-28,-79],
   [-78,4,77,79],
   [-78,26,77,79],
   [-4,-26,-77],
   [-4,-26,-79],
   [-79,6,77,78]]

private def chunk10 : List (List Int) :=
  [[-79,24,77,78],
   [-6,-24,-77],
   [-6,-24,-78],
   [-80,1],
   [-80,29],
   [80,-1,-29],
   [-81,3],
   [-81,27],
   [81,-3,-27],
   [-82,5],
   [-82,25],
   [82,-5,-25],
   [-80,2,81,82],
   [-80,30,81,82],
   [-2,-30,-81],
   [-2,-30,-82],
   [-81,4,80,82],
   [-81,28,80,82],
   [-4,-28,-80],
   [-4,-28,-82],
   [-82,6,80,81],
   [-82,26,80,81],
   [-6,-26,-80],
   [-6,-26,-81]]

private def chunk11 : List (List Int) :=
  [[-83,1],
   [-83,31],
   [83,-1,-31],
   [-84,3],
   [-84,29],
   [84,-3,-29],
   [-85,5],
   [-85,27],
   [85,-5,-27],
   [-83,2,84,85],
   [-83,32,84,85],
   [-2,-32,-84],
   [-2,-32,-85],
   [-84,4,83,85],
   [-84,30,83,85],
   [-4,-30,-83],
   [-4,-30,-85],
   [-85,6,83,84],
   [-85,28,83,84],
   [-6,-28,-83],
   [-6,-28,-84],
   [-86,1],
   [-86,33],
   [86,-1,-33]]

private def chunk12 : List (List Int) :=
  [[-87,3],
   [-87,31],
   [87,-3,-31],
   [-88,5],
   [-88,29],
   [88,-5,-29],
   [-86,2,87,88],
   [-86,34,87,88],
   [-2,-34,-87],
   [-2,-34,-88],
   [-87,4,86,88],
   [-87,32,86,88],
   [-4,-32,-86],
   [-4,-32,-88],
   [-88,6,86,87],
   [-88,30,86,87],
   [-6,-30,-86],
   [-6,-30,-87],
   [-89,1],
   [-89,35],
   [89,-1,-35],
   [-90,3],
   [-90,33],
   [90,-3,-33]]

private def chunk13 : List (List Int) :=
  [[-91,5],
   [-91,31],
   [91,-5,-31],
   [-89,2,90,91],
   [-89,36,90,91],
   [-2,-36,-90],
   [-2,-36,-91],
   [-90,4,89,91],
   [-90,34,89,91],
   [-4,-34,-89],
   [-4,-34,-91],
   [-91,6,89,90],
   [-91,32,89,90],
   [-6,-32,-89],
   [-6,-32,-90],
   [-92,1],
   [-92,37],
   [92,-1,-37],
   [-93,3],
   [-93,35],
   [93,-3,-35],
   [-94,5],
   [-94,33],
   [94,-5,-33]]

private def chunk14 : List (List Int) :=
  [[-92,2,93,94],
   [-92,38,93,94],
   [-2,-38,-93],
   [-2,-38,-94],
   [-93,4,92,94],
   [-93,36,92,94],
   [-4,-36,-92],
   [-4,-36,-94],
   [-94,6,92,93],
   [-94,34,92,93],
   [-6,-34,-92],
   [-6,-34,-93],
   [-95,1],
   [-95,39],
   [95,-1,-39],
   [-96,3],
   [-96,37],
   [96,-3,-37],
   [-97,5],
   [-97,35],
   [97,-5,-35],
   [-95,2,96,97],
   [-95,40,96,97],
   [-2,-40,-96]]

private def chunk15 : List (List Int) :=
  [[-2,-40,-97],
   [-96,4,95,97],
   [-96,38,95,97],
   [-4,-38,-95],
   [-4,-38,-97],
   [-97,6,95,96],
   [-97,36,95,96],
   [-6,-36,-95],
   [-6,-36,-96],
   [-98,1],
   [-98,41],
   [98,-1,-41],
   [-99,3],
   [-99,39],
   [99,-3,-39],
   [-100,5],
   [-100,37],
   [100,-5,-37],
   [-98,2,99,100],
   [-98,42,99,100],
   [-2,-42,-99],
   [-2,-42,-100],
   [-99,4,98,100],
   [-99,40,98,100]]

private def chunk16 : List (List Int) :=
  [[-4,-40,-98],
   [-4,-40,-100],
   [-100,6,98,99],
   [-100,38,98,99],
   [-6,-38,-98],
   [-6,-38,-99],
   [-101,1],
   [-101,43],
   [101,-1,-43],
   [-102,3],
   [-102,41],
   [102,-3,-41],
   [-103,5],
   [-103,39],
   [103,-5,-39],
   [-101,2,102,103],
   [-101,44,102,103],
   [-2,-44,-102],
   [-2,-44,-103],
   [-102,4,101,103],
   [-102,42,101,103],
   [-4,-42,-101],
   [-4,-42,-103],
   [-103,6,101,102]]

private def chunk17 : List (List Int) :=
  [[-103,40,101,102],
   [-6,-40,-101],
   [-6,-40,-102],
   [-104,1],
   [-104,45],
   [104,-1,-45],
   [-105,3],
   [-105,43],
   [105,-3,-43],
   [-106,5],
   [-106,41],
   [106,-5,-41],
   [-104,2,105,106],
   [-104,46,105,106],
   [-2,-46,-105],
   [-2,-46,-106],
   [-105,4,104,106],
   [-105,44,104,106],
   [-4,-44,-104],
   [-4,-44,-106],
   [-106,6,104,105],
   [-106,42,104,105],
   [-6,-42,-104],
   [-6,-42,-105]]

private def chunk18 : List (List Int) :=
  [[-107,3],
   [-107,45],
   [107,-3,-45],
   [-108,5],
   [-108,43],
   [108,-5,-43],
   [-107,4,108],
   [-107,46,108],
   [-4,-46,-108],
   [-108,6,107],
   [-108,44,107],
   [-6,-44,-107],
   [-109,5],
   [-109,45],
   [109,-5,-45],
   [-109,6],
   [-109,46]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,45] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-2] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,3] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-4] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-6] := hm 1 10 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,48,49] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-7] := hm 1 15 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,9] := hm 1 19 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-9] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-7] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-52] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51] := hm 2 3 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-11] := hm 2 8 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-9] := hm 2 11 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5,-7] := hm 2 14 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-54] := hm 2 17 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-53] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-54] := hm 3 2 _ rfl

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h6 hm _s0 v0

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h25 hm _s0 v0

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h29 hm v0 _s0

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h35 hm v0 _s0

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h454 hm arg
  have _s1 : ¬p 48 := fun arg => h455 hm arg
  exact h37 hm _s0 v0 _s1

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h456 hm arg)
  exact h31 hm _s0 v0

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h456 hm arg)
  exact h32 hm _s0 v0

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h450 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h452 hm arg)
  exact h40 hm v0 _s0 _s1

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h45 hm v0 _s0 v1

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h457 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h452 hm arg)
  exact h48 hm v0 _s0 _s1

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 51 := Classical.byContradiction (fun arg => h461 hm arg)
  exact h51 hm _s0 v0 _s1

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 51 := Classical.byContradiction (fun arg => h461 hm arg)
  have _s1 : ¬p 3 := fun arg => h458 hm arg
  exact h52 hm _s0 _s1 v0

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 50 := Classical.byContradiction (fun arg => h463 hm arg)
  exact h44 hm _s0 v0

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h457 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h60 hm v0 _s0 _s1

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h451 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h452 hm arg)
  exact h63 hm v0 _s0 _s1

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 53 := Classical.byContradiction (fun arg => h466 hm arg)
  exact h66 hm _s0 v0 _s1

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h74 hm _s0 _s1 v0

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 52 := fun arg => h469 hm arg
  exact h465 hm _s0 v0

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h26 hm arg)
  have _s2 : p 53 := Classical.byContradiction (fun arg => h466 hm arg)
  exact h75 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h471 hm)

theorem decoded : (numeric data).relabel (decode 2 19) = specification 2 19 [] := by rfl

theorem covered : (specification 2 19 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 19) unsat

#print axioms covered

end Green28R06.Pair02x19

