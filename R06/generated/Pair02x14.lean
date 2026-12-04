import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x14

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
   [8],
   [36],
   [-37,1],
   [-37,-2]]

private def chunk1 : List (List Int) :=
  [[37,-1,2],
   [-38,3],
   [-38,-4],
   [38,-3,4],
   [-39,5],
   [-39,-6],
   [39,-5,6],
   [37,38,39],
   [-40,1],
   [-40,7],
   [40,-1,-7],
   [-40,2],
   [-40,8],
   [-41,1],
   [-41,9],
   [41,-1,-9],
   [-42,3],
   [-42,7],
   [42,-3,-7],
   [-41,2,42],
   [-41,10,42],
   [-2,-10,-42],
   [-42,4,41],
   [-42,8,41]]

private def chunk2 : List (List Int) :=
  [[-4,-8,-41],
   [-43,1],
   [-43,11],
   [43,-1,-11],
   [-44,3],
   [-44,9],
   [44,-3,-9],
   [-45,5],
   [-45,7],
   [45,-5,-7],
   [-43,2,44,45],
   [-43,12,44,45],
   [-2,-12,-44],
   [-2,-12,-45],
   [-44,4,43,45],
   [-44,10,43,45],
   [-4,-10,-43],
   [-4,-10,-45],
   [-45,6,43,44],
   [-45,8,43,44],
   [-6,-8,-43],
   [-6,-8,-44],
   [-46,1],
   [-46,13]]

private def chunk3 : List (List Int) :=
  [[46,-1,-13],
   [-47,3],
   [-47,11],
   [47,-3,-11],
   [-48,5],
   [-48,9],
   [48,-5,-9],
   [-46,2,47,48],
   [-46,14,47,48],
   [-2,-14,-47],
   [-2,-14,-48],
   [-47,4,46,48],
   [-47,12,46,48],
   [-4,-12,-46],
   [-4,-12,-48],
   [-48,6,46,47],
   [-48,10,46,47],
   [-6,-10,-46],
   [-6,-10,-47],
   [-49,1],
   [-49,15],
   [49,-1,-15],
   [-50,3],
   [-50,13]]

private def chunk4 : List (List Int) :=
  [[50,-3,-13],
   [-51,5],
   [-51,11],
   [51,-5,-11],
   [-49,2,50,51],
   [-49,16,50,51],
   [-2,-16,-50],
   [-2,-16,-51],
   [-50,4,49,51],
   [-50,14,49,51],
   [-4,-14,-49],
   [-4,-14,-51],
   [-51,6,49,50],
   [-51,12,49,50],
   [-6,-12,-49],
   [-6,-12,-50],
   [-52,1],
   [-52,17],
   [52,-1,-17],
   [-53,3],
   [-53,15],
   [53,-3,-15],
   [-54,5],
   [-54,13]]

private def chunk5 : List (List Int) :=
  [[54,-5,-13],
   [-52,2,53,54],
   [-52,18,53,54],
   [-2,-18,-53],
   [-2,-18,-54],
   [-53,4,52,54],
   [-53,16,52,54],
   [-4,-16,-52],
   [-4,-16,-54],
   [-54,6,52,53],
   [-54,14,52,53],
   [-6,-14,-52],
   [-6,-14,-53],
   [-55,1],
   [-55,19],
   [55,-1,-19],
   [-56,3],
   [-56,17],
   [56,-3,-17],
   [-57,5],
   [-57,15],
   [57,-5,-15],
   [-55,2,56,57],
   [-55,20,56,57]]

private def chunk6 : List (List Int) :=
  [[-2,-20,-56],
   [-2,-20,-57],
   [-56,4,55,57],
   [-56,18,55,57],
   [-4,-18,-55],
   [-4,-18,-57],
   [-57,6,55,56],
   [-57,16,55,56],
   [-6,-16,-55],
   [-6,-16,-56],
   [-58,1],
   [-58,21],
   [58,-1,-21],
   [-59,3],
   [-59,19],
   [59,-3,-19],
   [-60,5],
   [-60,17],
   [60,-5,-17],
   [-58,2,59,60],
   [-58,22,59,60],
   [-2,-22,-59],
   [-2,-22,-60],
   [-59,4,58,60]]

private def chunk7 : List (List Int) :=
  [[-59,20,58,60],
   [-4,-20,-58],
   [-4,-20,-60],
   [-60,6,58,59],
   [-60,18,58,59],
   [-6,-18,-58],
   [-6,-18,-59],
   [-61,1],
   [-61,23],
   [61,-1,-23],
   [-62,3],
   [-62,21],
   [62,-3,-21],
   [-63,5],
   [-63,19],
   [63,-5,-19],
   [-61,2,62,63],
   [-61,24,62,63],
   [-2,-24,-62],
   [-2,-24,-63],
   [-62,4,61,63],
   [-62,22,61,63],
   [-4,-22,-61],
   [-4,-22,-63]]

private def chunk8 : List (List Int) :=
  [[-63,6,61,62],
   [-63,20,61,62],
   [-6,-20,-61],
   [-6,-20,-62],
   [-64,1],
   [-64,25],
   [64,-1,-25],
   [-65,3],
   [-65,23],
   [65,-3,-23],
   [-66,5],
   [-66,21],
   [66,-5,-21],
   [-64,2,65,66],
   [-64,26,65,66],
   [-2,-26,-65],
   [-2,-26,-66],
   [-65,4,64,66],
   [-65,24,64,66],
   [-4,-24,-64],
   [-4,-24,-66],
   [-66,6,64,65],
   [-66,22,64,65],
   [-6,-22,-64]]

private def chunk9 : List (List Int) :=
  [[-6,-22,-65],
   [-67,1],
   [-67,27],
   [67,-1,-27],
   [-68,3],
   [-68,25],
   [68,-3,-25],
   [-69,5],
   [-69,23],
   [69,-5,-23],
   [-67,2,68,69],
   [-67,28,68,69],
   [-2,-28,-68],
   [-2,-28,-69],
   [-68,4,67,69],
   [-68,26,67,69],
   [-4,-26,-67],
   [-4,-26,-69],
   [-69,6,67,68],
   [-69,24,67,68],
   [-6,-24,-67],
   [-6,-24,-68],
   [-70,1],
   [-70,29]]

private def chunk10 : List (List Int) :=
  [[70,-1,-29],
   [-71,3],
   [-71,27],
   [71,-3,-27],
   [-72,5],
   [-72,25],
   [72,-5,-25],
   [-70,2,71,72],
   [-70,30,71,72],
   [-2,-30,-71],
   [-2,-30,-72],
   [-71,4,70,72],
   [-71,28,70,72],
   [-4,-28,-70],
   [-4,-28,-72],
   [-72,6,70,71],
   [-72,26,70,71],
   [-6,-26,-70],
   [-6,-26,-71],
   [-73,1],
   [-73,31],
   [73,-1,-31],
   [-74,3],
   [-74,29]]

private def chunk11 : List (List Int) :=
  [[74,-3,-29],
   [-75,5],
   [-75,27],
   [75,-5,-27],
   [-73,2,74,75],
   [-73,32,74,75],
   [-2,-32,-74],
   [-2,-32,-75],
   [-74,4,73,75],
   [-74,30,73,75],
   [-4,-30,-73],
   [-4,-30,-75],
   [-75,6,73,74],
   [-75,28,73,74],
   [-6,-28,-73],
   [-6,-28,-74],
   [-76,1],
   [-76,33],
   [76,-1,-33],
   [-77,3],
   [-77,31],
   [77,-3,-31],
   [-78,5],
   [-78,29]]

private def chunk12 : List (List Int) :=
  [[78,-5,-29],
   [-76,2,77,78],
   [-76,34,77,78],
   [-2,-34,-77],
   [-2,-34,-78],
   [-77,4,76,78],
   [-77,32,76,78],
   [-4,-32,-76],
   [-4,-32,-78],
   [-78,6,76,77],
   [-78,30,76,77],
   [-6,-30,-76],
   [-6,-30,-77],
   [-79,1],
   [-79,35],
   [79,-1,-35],
   [-80,3],
   [-80,33],
   [80,-3,-33],
   [-81,5],
   [-81,31],
   [81,-5,-31],
   [-79,2,80,81],
   [-79,36,80,81]]

private def chunk13 : List (List Int) :=
  [[-2,-36,-80],
   [-2,-36,-81],
   [-80,4,79,81],
   [-80,34,79,81],
   [-4,-34,-79],
   [-4,-34,-81],
   [-81,6,79,80],
   [-81,32,79,80],
   [-6,-32,-79],
   [-6,-32,-80],
   [-82,3],
   [-82,35],
   [82,-3,-35],
   [-83,5],
   [-83,33],
   [83,-5,-33],
   [-82,4,83],
   [-82,36,83],
   [-4,-36,-83],
   [-83,6,82],
   [-83,34,82],
   [-6,-34,-82],
   [-84,5],
   [-84,35]]

private def chunk14 : List (List Int) :=
  [[84,-5,-35],
   [-84,6],
   [-84,36]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-2] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,3] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-4] := hm 1 2 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-6] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38,39] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-7] := hm 1 10 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,9] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-9] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3,-7] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-42] := hm 1 21 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,4,41] := hm 1 22 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-11] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3,-9] := hm 2 6 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-5,-7] := hm 2 9 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-44] := hm 2 12 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-43] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-44] := hm 2 21 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h6 hm _s0 v0

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h20 hm _s0 v0

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h24 hm v0 _s0

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h30 hm v0 _s0

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h344 hm arg
  have _s1 : ¬p 38 := fun arg => h345 hm arg
  exact h32 hm _s0 v0 _s1

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h346 hm arg)
  exact h26 hm _s0 v0

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h346 hm arg)
  exact h27 hm _s0 v0

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h340 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h342 hm arg)
  exact h35 hm v0 _s0 _s1

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h340 hm arg)
  exact h40 hm v0 _s0 v1

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h347 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h342 hm arg)
  exact h43 hm v0 _s0 _s1

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h351 hm arg)
  exact h46 hm _s0 v0 _s1

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h351 hm arg)
  have _s1 : ¬p 3 := fun arg => h348 hm arg
  exact h47 hm _s0 _s1 v0

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 40 := Classical.byContradiction (fun arg => h353 hm arg)
  exact h39 hm _s0 v0

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h340 hm arg)
  exact h52 hm v0 _s0 v1

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h347 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h354 hm arg)
  exact h55 hm v0 _s0 _s1

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h341 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h342 hm arg)
  exact h58 hm v0 _s0 _s1

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h61 hm _s0 v0 _s1

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h69 hm _s0 _s1 v0

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h359 hm arg
  exact h355 hm _s0 v0

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h21 hm arg)
  have _s2 : p 43 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h70 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h361 hm)

theorem decoded : (numeric data).relabel (decode 2 14) = specification 2 14 [] := by rfl

theorem covered : (specification 2 14 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 14) unsat

#print axioms covered

end Green28R06.Pair02x14

