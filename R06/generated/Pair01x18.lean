import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x18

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
   [6]]

private def chunk1 : List (List Int) :=
  [[42],
   [-43,1],
   [-43,-2],
   [43,-1,2],
   [-44,3],
   [-44,-4],
   [44,-3,4],
   [43,44],
   [-45,1],
   [-45,5],
   [45,-1,-5],
   [-45,2],
   [-45,6],
   [-46,1],
   [-46,7],
   [46,-1,-7],
   [-47,3],
   [-47,5],
   [47,-3,-5],
   [-46,2,47],
   [-46,8,47],
   [-2,-8,-47],
   [-47,4,46],
   [-47,6,46]]

private def chunk2 : List (List Int) :=
  [[-4,-6,-46],
   [-48,1],
   [-48,9],
   [48,-1,-9],
   [-49,3],
   [-49,7],
   [49,-3,-7],
   [-48,2,49],
   [-48,10,49],
   [-2,-10,-49],
   [-49,4,48],
   [-49,8,48],
   [-4,-8,-48],
   [-50,1],
   [-50,11],
   [50,-1,-11],
   [-51,3],
   [-51,9],
   [51,-3,-9],
   [-50,2,51],
   [-50,12,51],
   [-2,-12,-51],
   [-51,4,50],
   [-51,10,50]]

private def chunk3 : List (List Int) :=
  [[-4,-10,-50],
   [-52,1],
   [-52,13],
   [52,-1,-13],
   [-53,3],
   [-53,11],
   [53,-3,-11],
   [-52,2,53],
   [-52,14,53],
   [-2,-14,-53],
   [-53,4,52],
   [-53,12,52],
   [-4,-12,-52],
   [-54,1],
   [-54,15],
   [54,-1,-15],
   [-55,3],
   [-55,13],
   [55,-3,-13],
   [-54,2,55],
   [-54,16,55],
   [-2,-16,-55],
   [-55,4,54],
   [-55,14,54]]

private def chunk4 : List (List Int) :=
  [[-4,-14,-54],
   [-56,1],
   [-56,17],
   [56,-1,-17],
   [-57,3],
   [-57,15],
   [57,-3,-15],
   [-56,2,57],
   [-56,18,57],
   [-2,-18,-57],
   [-57,4,56],
   [-57,16,56],
   [-4,-16,-56],
   [-58,1],
   [-58,19],
   [58,-1,-19],
   [-59,3],
   [-59,17],
   [59,-3,-17],
   [-58,2,59],
   [-58,20,59],
   [-2,-20,-59],
   [-59,4,58],
   [-59,18,58]]

private def chunk5 : List (List Int) :=
  [[-4,-18,-58],
   [-60,1],
   [-60,21],
   [60,-1,-21],
   [-61,3],
   [-61,19],
   [61,-3,-19],
   [-60,2,61],
   [-60,22,61],
   [-2,-22,-61],
   [-61,4,60],
   [-61,20,60],
   [-4,-20,-60],
   [-62,1],
   [-62,23],
   [62,-1,-23],
   [-63,3],
   [-63,21],
   [63,-3,-21],
   [-62,2,63],
   [-62,24,63],
   [-2,-24,-63],
   [-63,4,62],
   [-63,22,62]]

private def chunk6 : List (List Int) :=
  [[-4,-22,-62],
   [-64,1],
   [-64,25],
   [64,-1,-25],
   [-65,3],
   [-65,23],
   [65,-3,-23],
   [-64,2,65],
   [-64,26,65],
   [-2,-26,-65],
   [-65,4,64],
   [-65,24,64],
   [-4,-24,-64],
   [-66,1],
   [-66,27],
   [66,-1,-27],
   [-67,3],
   [-67,25],
   [67,-3,-25],
   [-66,2,67],
   [-66,28,67],
   [-2,-28,-67],
   [-67,4,66],
   [-67,26,66]]

private def chunk7 : List (List Int) :=
  [[-4,-26,-66],
   [-68,1],
   [-68,29],
   [68,-1,-29],
   [-69,3],
   [-69,27],
   [69,-3,-27],
   [-68,2,69],
   [-68,30,69],
   [-2,-30,-69],
   [-69,4,68],
   [-69,28,68],
   [-4,-28,-68],
   [-70,1],
   [-70,31],
   [70,-1,-31],
   [-71,3],
   [-71,29],
   [71,-3,-29],
   [-70,2,71],
   [-70,32,71],
   [-2,-32,-71],
   [-71,4,70],
   [-71,30,70]]

private def chunk8 : List (List Int) :=
  [[-4,-30,-70],
   [-72,1],
   [-72,33],
   [72,-1,-33],
   [-73,3],
   [-73,31],
   [73,-3,-31],
   [-72,2,73],
   [-72,34,73],
   [-2,-34,-73],
   [-73,4,72],
   [-73,32,72],
   [-4,-32,-72],
   [-74,1],
   [-74,35],
   [74,-1,-35],
   [-75,3],
   [-75,33],
   [75,-3,-33],
   [-74,2,75],
   [-74,36,75],
   [-2,-36,-75],
   [-75,4,74],
   [-75,34,74]]

private def chunk9 : List (List Int) :=
  [[-4,-34,-74],
   [-76,1],
   [-76,37],
   [76,-1,-37],
   [-77,3],
   [-77,35],
   [77,-3,-35],
   [-76,2,77],
   [-76,38,77],
   [-2,-38,-77],
   [-77,4,76],
   [-77,36,76],
   [-4,-36,-76],
   [-78,1],
   [-78,39],
   [78,-1,-39],
   [-79,3],
   [-79,37],
   [79,-3,-37],
   [-78,2,79],
   [-78,40,79],
   [-2,-40,-79],
   [-79,4,78],
   [-79,38,78]]

private def chunk10 : List (List Int) :=
  [[-4,-38,-78],
   [-80,1],
   [-80,41],
   [80,-1,-41],
   [-81,3],
   [-81,39],
   [81,-3,-39],
   [-80,2,81],
   [-80,42,81],
   [-2,-42,-81],
   [-81,4,80],
   [-81,40,80],
   [-4,-40,-80],
   [-82,3],
   [-82,41],
   [82,-3,-41],
   [-82,4],
   [-82,42]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-2] := hm 1 2 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-4] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,44] := hm 1 7 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h5 hm _s0 v0

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h23 hm _s0 v0

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h27 hm v0 _s0

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h30 hm v0 _s0

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 42 := fun arg => h263 hm arg
  have _s1 : ¬p 43 := fun arg => h264 hm arg
  exact h32 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h265 hm)

theorem decoded : (numeric data).relabel (decode 1 18) = specification 1 18 [] := by rfl

theorem covered : (specification 1 18 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 18) unsat

#print axioms covered

end Green28R06.Pair01x18

