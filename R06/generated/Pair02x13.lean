import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x13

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
   [8],
   [34],
   [-35,1],
   [-35,-2],
   [35,-1,2]]

private def chunk1 : List (List Int) :=
  [[-36,3],
   [-36,-4],
   [36,-3,4],
   [-37,5],
   [-37,-6],
   [37,-5,6],
   [35,36,37],
   [-38,1],
   [-38,7],
   [38,-1,-7],
   [-38,2],
   [-38,8],
   [-39,1],
   [-39,9],
   [39,-1,-9],
   [-40,3],
   [-40,7],
   [40,-3,-7],
   [-39,2,40],
   [-39,10,40],
   [-2,-10,-40],
   [-40,4,39],
   [-40,8,39],
   [-4,-8,-39]]

private def chunk2 : List (List Int) :=
  [[-41,1],
   [-41,11],
   [41,-1,-11],
   [-42,3],
   [-42,9],
   [42,-3,-9],
   [-43,5],
   [-43,7],
   [43,-5,-7],
   [-41,2,42,43],
   [-41,12,42,43],
   [-2,-12,-42],
   [-2,-12,-43],
   [-42,4,41,43],
   [-42,10,41,43],
   [-4,-10,-41],
   [-4,-10,-43],
   [-43,6,41,42],
   [-43,8,41,42],
   [-6,-8,-41],
   [-6,-8,-42],
   [-44,1],
   [-44,13],
   [44,-1,-13]]

private def chunk3 : List (List Int) :=
  [[-45,3],
   [-45,11],
   [45,-3,-11],
   [-46,5],
   [-46,9],
   [46,-5,-9],
   [-44,2,45,46],
   [-44,14,45,46],
   [-2,-14,-45],
   [-2,-14,-46],
   [-45,4,44,46],
   [-45,12,44,46],
   [-4,-12,-44],
   [-4,-12,-46],
   [-46,6,44,45],
   [-46,10,44,45],
   [-6,-10,-44],
   [-6,-10,-45],
   [-47,1],
   [-47,15],
   [47,-1,-15],
   [-48,3],
   [-48,13],
   [48,-3,-13]]

private def chunk4 : List (List Int) :=
  [[-49,5],
   [-49,11],
   [49,-5,-11],
   [-47,2,48,49],
   [-47,16,48,49],
   [-2,-16,-48],
   [-2,-16,-49],
   [-48,4,47,49],
   [-48,14,47,49],
   [-4,-14,-47],
   [-4,-14,-49],
   [-49,6,47,48],
   [-49,12,47,48],
   [-6,-12,-47],
   [-6,-12,-48],
   [-50,1],
   [-50,17],
   [50,-1,-17],
   [-51,3],
   [-51,15],
   [51,-3,-15],
   [-52,5],
   [-52,13],
   [52,-5,-13]]

private def chunk5 : List (List Int) :=
  [[-50,2,51,52],
   [-50,18,51,52],
   [-2,-18,-51],
   [-2,-18,-52],
   [-51,4,50,52],
   [-51,16,50,52],
   [-4,-16,-50],
   [-4,-16,-52],
   [-52,6,50,51],
   [-52,14,50,51],
   [-6,-14,-50],
   [-6,-14,-51],
   [-53,1],
   [-53,19],
   [53,-1,-19],
   [-54,3],
   [-54,17],
   [54,-3,-17],
   [-55,5],
   [-55,15],
   [55,-5,-15],
   [-53,2,54,55],
   [-53,20,54,55],
   [-2,-20,-54]]

private def chunk6 : List (List Int) :=
  [[-2,-20,-55],
   [-54,4,53,55],
   [-54,18,53,55],
   [-4,-18,-53],
   [-4,-18,-55],
   [-55,6,53,54],
   [-55,16,53,54],
   [-6,-16,-53],
   [-6,-16,-54],
   [-56,1],
   [-56,21],
   [56,-1,-21],
   [-57,3],
   [-57,19],
   [57,-3,-19],
   [-58,5],
   [-58,17],
   [58,-5,-17],
   [-56,2,57,58],
   [-56,22,57,58],
   [-2,-22,-57],
   [-2,-22,-58],
   [-57,4,56,58],
   [-57,20,56,58]]

private def chunk7 : List (List Int) :=
  [[-4,-20,-56],
   [-4,-20,-58],
   [-58,6,56,57],
   [-58,18,56,57],
   [-6,-18,-56],
   [-6,-18,-57],
   [-59,1],
   [-59,23],
   [59,-1,-23],
   [-60,3],
   [-60,21],
   [60,-3,-21],
   [-61,5],
   [-61,19],
   [61,-5,-19],
   [-59,2,60,61],
   [-59,24,60,61],
   [-2,-24,-60],
   [-2,-24,-61],
   [-60,4,59,61],
   [-60,22,59,61],
   [-4,-22,-59],
   [-4,-22,-61],
   [-61,6,59,60]]

private def chunk8 : List (List Int) :=
  [[-61,20,59,60],
   [-6,-20,-59],
   [-6,-20,-60],
   [-62,1],
   [-62,25],
   [62,-1,-25],
   [-63,3],
   [-63,23],
   [63,-3,-23],
   [-64,5],
   [-64,21],
   [64,-5,-21],
   [-62,2,63,64],
   [-62,26,63,64],
   [-2,-26,-63],
   [-2,-26,-64],
   [-63,4,62,64],
   [-63,24,62,64],
   [-4,-24,-62],
   [-4,-24,-64],
   [-64,6,62,63],
   [-64,22,62,63],
   [-6,-22,-62],
   [-6,-22,-63]]

private def chunk9 : List (List Int) :=
  [[-65,1],
   [-65,27],
   [65,-1,-27],
   [-66,3],
   [-66,25],
   [66,-3,-25],
   [-67,5],
   [-67,23],
   [67,-5,-23],
   [-65,2,66,67],
   [-65,28,66,67],
   [-2,-28,-66],
   [-2,-28,-67],
   [-66,4,65,67],
   [-66,26,65,67],
   [-4,-26,-65],
   [-4,-26,-67],
   [-67,6,65,66],
   [-67,24,65,66],
   [-6,-24,-65],
   [-6,-24,-66],
   [-68,1],
   [-68,29],
   [68,-1,-29]]

private def chunk10 : List (List Int) :=
  [[-69,3],
   [-69,27],
   [69,-3,-27],
   [-70,5],
   [-70,25],
   [70,-5,-25],
   [-68,2,69,70],
   [-68,30,69,70],
   [-2,-30,-69],
   [-2,-30,-70],
   [-69,4,68,70],
   [-69,28,68,70],
   [-4,-28,-68],
   [-4,-28,-70],
   [-70,6,68,69],
   [-70,26,68,69],
   [-6,-26,-68],
   [-6,-26,-69],
   [-71,1],
   [-71,31],
   [71,-1,-31],
   [-72,3],
   [-72,29],
   [72,-3,-29]]

private def chunk11 : List (List Int) :=
  [[-73,5],
   [-73,27],
   [73,-5,-27],
   [-71,2,72,73],
   [-71,32,72,73],
   [-2,-32,-72],
   [-2,-32,-73],
   [-72,4,71,73],
   [-72,30,71,73],
   [-4,-30,-71],
   [-4,-30,-73],
   [-73,6,71,72],
   [-73,28,71,72],
   [-6,-28,-71],
   [-6,-28,-72],
   [-74,1],
   [-74,33],
   [74,-1,-33],
   [-75,3],
   [-75,31],
   [75,-3,-31],
   [-76,5],
   [-76,29],
   [76,-5,-29]]

private def chunk12 : List (List Int) :=
  [[-74,2,75,76],
   [-74,34,75,76],
   [-2,-34,-75],
   [-2,-34,-76],
   [-75,4,74,76],
   [-75,32,74,76],
   [-4,-32,-74],
   [-4,-32,-76],
   [-76,6,74,75],
   [-76,30,74,75],
   [-6,-30,-74],
   [-6,-30,-75],
   [-77,3],
   [-77,33],
   [77,-3,-33],
   [-78,5],
   [-78,31],
   [78,-5,-31],
   [-77,4,78],
   [-77,34,78],
   [-4,-34,-78],
   [-78,6,77],
   [-78,32,77],
   [-6,-32,-77]]

private def chunk13 : List (List Int) :=
  [[-79,5],
   [-79,33],
   [79,-5,-33],
   [-79,6],
   [-79,34]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-2] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,3] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-4] := hm 1 1 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-6] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,36,37] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-7] := hm 1 9 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,9] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-9] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3,-7] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-40] := hm 1 20 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,4,39] := hm 1 21 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-11] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3,-9] := hm 2 5 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5,-7] := hm 2 8 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-42] := hm 2 11 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-41] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-42] := hm 2 20 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h6 hm _s0 v0

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h19 hm _s0 v0

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h23 hm v0 _s0

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h29 hm v0 _s0

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h322 hm arg
  have _s1 : ¬p 36 := fun arg => h323 hm arg
  exact h31 hm _s0 v0 _s1

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h324 hm arg)
  exact h25 hm _s0 v0

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h324 hm arg)
  exact h26 hm _s0 v0

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h318 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h320 hm arg)
  exact h34 hm v0 _s0 _s1

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h318 hm arg)
  exact h39 hm v0 _s0 v1

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h325 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h320 hm arg)
  exact h42 hm v0 _s0 _s1

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h329 hm arg)
  exact h45 hm _s0 v0 _s1

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h329 hm arg)
  have _s1 : ¬p 3 := fun arg => h326 hm arg
  exact h46 hm _s0 _s1 v0

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 38 := Classical.byContradiction (fun arg => h331 hm arg)
  exact h38 hm _s0 v0

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h318 hm arg)
  exact h51 hm v0 _s0 v1

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h325 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h54 hm v0 _s0 _s1

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h319 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h320 hm arg)
  exact h57 hm v0 _s0 _s1

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h334 hm arg)
  exact h60 hm _s0 v0 _s1

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h68 hm _s0 _s1 v0

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h337 hm arg
  exact h333 hm _s0 v0

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h20 hm arg)
  have _s2 : p 41 := Classical.byContradiction (fun arg => h334 hm arg)
  exact h69 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h339 hm)

theorem decoded : (numeric data).relabel (decode 2 13) = specification 2 13 [] := by rfl

theorem covered : (specification 2 13 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 13) unsat

#print axioms covered

end Green28R06.Pair02x13

