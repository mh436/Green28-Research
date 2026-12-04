import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x17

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
   [8]]

private def chunk1 : List (List Int) :=
  [[42],
   [-43,1],
   [-43,-2],
   [43,-1,2],
   [-44,3],
   [-44,-4],
   [44,-3,4],
   [-45,5],
   [-45,-6],
   [45,-5,6],
   [43,44,45],
   [-46,1],
   [-46,7],
   [46,-1,-7],
   [-46,2],
   [-46,8],
   [-47,1],
   [-47,9],
   [47,-1,-9],
   [-48,3],
   [-48,7],
   [48,-3,-7],
   [-47,2,48],
   [-47,10,48]]

private def chunk2 : List (List Int) :=
  [[-2,-10,-48],
   [-48,4,47],
   [-48,8,47],
   [-4,-8,-47],
   [-49,1],
   [-49,11],
   [49,-1,-11],
   [-50,3],
   [-50,9],
   [50,-3,-9],
   [-51,5],
   [-51,7],
   [51,-5,-7],
   [-49,2,50,51],
   [-49,12,50,51],
   [-2,-12,-50],
   [-2,-12,-51],
   [-50,4,49,51],
   [-50,10,49,51],
   [-4,-10,-49],
   [-4,-10,-51],
   [-51,6,49,50],
   [-51,8,49,50],
   [-6,-8,-49]]

private def chunk3 : List (List Int) :=
  [[-6,-8,-50],
   [-52,1],
   [-52,13],
   [52,-1,-13],
   [-53,3],
   [-53,11],
   [53,-3,-11],
   [-54,5],
   [-54,9],
   [54,-5,-9],
   [-52,2,53,54],
   [-52,14,53,54],
   [-2,-14,-53],
   [-2,-14,-54],
   [-53,4,52,54],
   [-53,12,52,54],
   [-4,-12,-52],
   [-4,-12,-54],
   [-54,6,52,53],
   [-54,10,52,53],
   [-6,-10,-52],
   [-6,-10,-53],
   [-55,1],
   [-55,15]]

private def chunk4 : List (List Int) :=
  [[55,-1,-15],
   [-56,3],
   [-56,13],
   [56,-3,-13],
   [-57,5],
   [-57,11],
   [57,-5,-11],
   [-55,2,56,57],
   [-55,16,56,57],
   [-2,-16,-56],
   [-2,-16,-57],
   [-56,4,55,57],
   [-56,14,55,57],
   [-4,-14,-55],
   [-4,-14,-57],
   [-57,6,55,56],
   [-57,12,55,56],
   [-6,-12,-55],
   [-6,-12,-56],
   [-58,1],
   [-58,17],
   [58,-1,-17],
   [-59,3],
   [-59,15]]

private def chunk5 : List (List Int) :=
  [[59,-3,-15],
   [-60,5],
   [-60,13],
   [60,-5,-13],
   [-58,2,59,60],
   [-58,18,59,60],
   [-2,-18,-59],
   [-2,-18,-60],
   [-59,4,58,60],
   [-59,16,58,60],
   [-4,-16,-58],
   [-4,-16,-60],
   [-60,6,58,59],
   [-60,14,58,59],
   [-6,-14,-58],
   [-6,-14,-59],
   [-61,1],
   [-61,19],
   [61,-1,-19],
   [-62,3],
   [-62,17],
   [62,-3,-17],
   [-63,5],
   [-63,15]]

private def chunk6 : List (List Int) :=
  [[63,-5,-15],
   [-61,2,62,63],
   [-61,20,62,63],
   [-2,-20,-62],
   [-2,-20,-63],
   [-62,4,61,63],
   [-62,18,61,63],
   [-4,-18,-61],
   [-4,-18,-63],
   [-63,6,61,62],
   [-63,16,61,62],
   [-6,-16,-61],
   [-6,-16,-62],
   [-64,1],
   [-64,21],
   [64,-1,-21],
   [-65,3],
   [-65,19],
   [65,-3,-19],
   [-66,5],
   [-66,17],
   [66,-5,-17],
   [-64,2,65,66],
   [-64,22,65,66]]

private def chunk7 : List (List Int) :=
  [[-2,-22,-65],
   [-2,-22,-66],
   [-65,4,64,66],
   [-65,20,64,66],
   [-4,-20,-64],
   [-4,-20,-66],
   [-66,6,64,65],
   [-66,18,64,65],
   [-6,-18,-64],
   [-6,-18,-65],
   [-67,1],
   [-67,23],
   [67,-1,-23],
   [-68,3],
   [-68,21],
   [68,-3,-21],
   [-69,5],
   [-69,19],
   [69,-5,-19],
   [-67,2,68,69],
   [-67,24,68,69],
   [-2,-24,-68],
   [-2,-24,-69],
   [-68,4,67,69]]

private def chunk8 : List (List Int) :=
  [[-68,22,67,69],
   [-4,-22,-67],
   [-4,-22,-69],
   [-69,6,67,68],
   [-69,20,67,68],
   [-6,-20,-67],
   [-6,-20,-68],
   [-70,1],
   [-70,25],
   [70,-1,-25],
   [-71,3],
   [-71,23],
   [71,-3,-23],
   [-72,5],
   [-72,21],
   [72,-5,-21],
   [-70,2,71,72],
   [-70,26,71,72],
   [-2,-26,-71],
   [-2,-26,-72],
   [-71,4,70,72],
   [-71,24,70,72],
   [-4,-24,-70],
   [-4,-24,-72]]

private def chunk9 : List (List Int) :=
  [[-72,6,70,71],
   [-72,22,70,71],
   [-6,-22,-70],
   [-6,-22,-71],
   [-73,1],
   [-73,27],
   [73,-1,-27],
   [-74,3],
   [-74,25],
   [74,-3,-25],
   [-75,5],
   [-75,23],
   [75,-5,-23],
   [-73,2,74,75],
   [-73,28,74,75],
   [-2,-28,-74],
   [-2,-28,-75],
   [-74,4,73,75],
   [-74,26,73,75],
   [-4,-26,-73],
   [-4,-26,-75],
   [-75,6,73,74],
   [-75,24,73,74],
   [-6,-24,-73]]

private def chunk10 : List (List Int) :=
  [[-6,-24,-74],
   [-76,1],
   [-76,29],
   [76,-1,-29],
   [-77,3],
   [-77,27],
   [77,-3,-27],
   [-78,5],
   [-78,25],
   [78,-5,-25],
   [-76,2,77,78],
   [-76,30,77,78],
   [-2,-30,-77],
   [-2,-30,-78],
   [-77,4,76,78],
   [-77,28,76,78],
   [-4,-28,-76],
   [-4,-28,-78],
   [-78,6,76,77],
   [-78,26,76,77],
   [-6,-26,-76],
   [-6,-26,-77],
   [-79,1],
   [-79,31]]

private def chunk11 : List (List Int) :=
  [[79,-1,-31],
   [-80,3],
   [-80,29],
   [80,-3,-29],
   [-81,5],
   [-81,27],
   [81,-5,-27],
   [-79,2,80,81],
   [-79,32,80,81],
   [-2,-32,-80],
   [-2,-32,-81],
   [-80,4,79,81],
   [-80,30,79,81],
   [-4,-30,-79],
   [-4,-30,-81],
   [-81,6,79,80],
   [-81,28,79,80],
   [-6,-28,-79],
   [-6,-28,-80],
   [-82,1],
   [-82,33],
   [82,-1,-33],
   [-83,3],
   [-83,31]]

private def chunk12 : List (List Int) :=
  [[83,-3,-31],
   [-84,5],
   [-84,29],
   [84,-5,-29],
   [-82,2,83,84],
   [-82,34,83,84],
   [-2,-34,-83],
   [-2,-34,-84],
   [-83,4,82,84],
   [-83,32,82,84],
   [-4,-32,-82],
   [-4,-32,-84],
   [-84,6,82,83],
   [-84,30,82,83],
   [-6,-30,-82],
   [-6,-30,-83],
   [-85,1],
   [-85,35],
   [85,-1,-35],
   [-86,3],
   [-86,33],
   [86,-3,-33],
   [-87,5],
   [-87,31]]

private def chunk13 : List (List Int) :=
  [[87,-5,-31],
   [-85,2,86,87],
   [-85,36,86,87],
   [-2,-36,-86],
   [-2,-36,-87],
   [-86,4,85,87],
   [-86,34,85,87],
   [-4,-34,-85],
   [-4,-34,-87],
   [-87,6,85,86],
   [-87,32,85,86],
   [-6,-32,-85],
   [-6,-32,-86],
   [-88,1],
   [-88,37],
   [88,-1,-37],
   [-89,3],
   [-89,35],
   [89,-3,-35],
   [-90,5],
   [-90,33],
   [90,-5,-33],
   [-88,2,89,90],
   [-88,38,89,90]]

private def chunk14 : List (List Int) :=
  [[-2,-38,-89],
   [-2,-38,-90],
   [-89,4,88,90],
   [-89,36,88,90],
   [-4,-36,-88],
   [-4,-36,-90],
   [-90,6,88,89],
   [-90,34,88,89],
   [-6,-34,-88],
   [-6,-34,-89],
   [-91,1],
   [-91,39],
   [91,-1,-39],
   [-92,3],
   [-92,37],
   [92,-3,-37],
   [-93,5],
   [-93,35],
   [93,-5,-35],
   [-91,2,92,93],
   [-91,40,92,93],
   [-2,-40,-92],
   [-2,-40,-93],
   [-92,4,91,93]]

private def chunk15 : List (List Int) :=
  [[-92,38,91,93],
   [-4,-38,-91],
   [-4,-38,-93],
   [-93,6,91,92],
   [-93,36,91,92],
   [-6,-36,-91],
   [-6,-36,-92],
   [-94,1],
   [-94,41],
   [94,-1,-41],
   [-95,3],
   [-95,39],
   [95,-3,-39],
   [-96,5],
   [-96,37],
   [96,-5,-37],
   [-94,2,95,96],
   [-94,42,95,96],
   [-2,-42,-95],
   [-2,-42,-96],
   [-95,4,94,96],
   [-95,40,94,96],
   [-4,-40,-94],
   [-4,-40,-96]]

private def chunk16 : List (List Int) :=
  [[-96,6,94,95],
   [-96,38,94,95],
   [-6,-38,-94],
   [-6,-38,-95],
   [-97,3],
   [-97,41],
   [97,-3,-41],
   [-98,5],
   [-98,39],
   [98,-5,-39],
   [-97,4,98],
   [-97,42,98],
   [-4,-42,-98],
   [-98,6,97],
   [-98,40,97],
   [-6,-40,-97],
   [-99,5],
   [-99,41],
   [99,-5,-41],
   [-99,6],
   [-99,42]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-2] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-4] := hm 1 5 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-6] := hm 1 8 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,44,45] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-7] := hm 1 13 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,9] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-9] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-7] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-48] := hm 2 0 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47] := hm 2 1 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-11] := hm 2 6 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-9] := hm 2 9 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5,-7] := hm 2 12 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-50] := hm 2 15 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-49] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-50] := hm 3 0 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h6 hm _s0 v0

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h23 hm _s0 v0

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h27 hm v0 _s0

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h33 hm v0 _s0

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h410 hm arg
  have _s1 : ¬p 44 := fun arg => h411 hm arg
  exact h35 hm _s0 v0 _s1

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h412 hm arg)
  exact h29 hm _s0 v0

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h412 hm arg)
  exact h30 hm _s0 v0

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h406 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h408 hm arg)
  exact h38 hm v0 _s0 _s1

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h406 hm arg)
  exact h43 hm v0 _s0 v1

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h413 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h408 hm arg)
  exact h46 hm v0 _s0 _s1

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 47 := Classical.byContradiction (fun arg => h417 hm arg)
  exact h49 hm _s0 v0 _s1

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h417 hm arg)
  have _s1 : ¬p 3 := fun arg => h414 hm arg
  exact h50 hm _s0 _s1 v0

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h419 hm arg)
  exact h42 hm _s0 v0

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h406 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h413 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h420 hm arg)
  exact h58 hm v0 _s0 _s1

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h407 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h408 hm arg)
  exact h61 hm v0 _s0 _s1

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h422 hm arg)
  exact h64 hm _s0 v0 _s1

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h72 hm _s0 _s1 v0

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h425 hm arg
  exact h421 hm _s0 v0

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h24 hm arg)
  have _s2 : p 49 := Classical.byContradiction (fun arg => h422 hm arg)
  exact h73 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h427 hm)

theorem decoded : (numeric data).relabel (decode 2 17) = specification 2 17 [] := by rfl

theorem covered : (specification 2 17 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 17) unsat

#print axioms covered

end Green28R06.Pair02x17

