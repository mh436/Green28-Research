import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x06

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [2],
   [14],
   [-16,15],
   [-18,17],
   [-20,19],
   [-22,21],
   [-24,23],
   [-26,25],
   [-28,27],
   [16],
   [28],
   [-29,1],
   [-29,-2],
   [29,-1,2],
   [-30,3],
   [-30,-4],
   [30,-3,4]]

private def chunk1 : List (List Int) :=
  [[-31,5],
   [-31,-6],
   [31,-5,6],
   [-32,7],
   [-32,-8],
   [32,-7,8],
   [-33,9],
   [-33,-10],
   [33,-9,10],
   [-34,11],
   [-34,-12],
   [34,-11,12],
   [-35,13],
   [-35,-14],
   [35,-13,14],
   [29,30,31,32,33,34,35],
   [-36,1],
   [-36,15],
   [36,-1,-15],
   [-36,2],
   [-36,16],
   [-37,1],
   [-37,17],
   [37,-1,-17]]

private def chunk2 : List (List Int) :=
  [[-38,3],
   [-38,15],
   [38,-3,-15],
   [-37,2,38],
   [-37,18,38],
   [-2,-18,-38],
   [-38,4,37],
   [-38,16,37],
   [-4,-16,-37],
   [-39,1],
   [-39,19],
   [39,-1,-19],
   [-40,3],
   [-40,17],
   [40,-3,-17],
   [-41,5],
   [-41,15],
   [41,-5,-15],
   [-39,2,40,41],
   [-39,20,40,41],
   [-2,-20,-40],
   [-2,-20,-41],
   [-40,4,39,41],
   [-40,18,39,41]]

private def chunk3 : List (List Int) :=
  [[-4,-18,-39],
   [-4,-18,-41],
   [-41,6,39,40],
   [-41,16,39,40],
   [-6,-16,-39],
   [-6,-16,-40],
   [-42,1],
   [-42,21],
   [42,-1,-21],
   [-43,3],
   [-43,19],
   [43,-3,-19],
   [-44,5],
   [-44,17],
   [44,-5,-17],
   [-45,7],
   [-45,15],
   [45,-7,-15],
   [-42,2,43,44,45],
   [-42,22,43,44,45],
   [-2,-22,-43],
   [-2,-22,-44],
   [-2,-22,-45],
   [-43,4,42,44,45]]

private def chunk4 : List (List Int) :=
  [[-43,20,42,44,45],
   [-4,-20,-42],
   [-4,-20,-44],
   [-4,-20,-45],
   [-44,6,42,43,45],
   [-44,18,42,43,45],
   [-6,-18,-42],
   [-6,-18,-43],
   [-6,-18,-45],
   [-45,8,42,43,44],
   [-45,16,42,43,44],
   [-8,-16,-42],
   [-8,-16,-43],
   [-8,-16,-44],
   [-46,1],
   [-46,23],
   [46,-1,-23],
   [-47,3],
   [-47,21],
   [47,-3,-21],
   [-48,5],
   [-48,19],
   [48,-5,-19],
   [-49,7]]

private def chunk5 : List (List Int) :=
  [[-49,17],
   [49,-7,-17],
   [-50,9],
   [-50,15],
   [50,-9,-15],
   [-46,2,47,48,49,50],
   [-46,24,47,48,49,50],
   [-2,-24,-47],
   [-2,-24,-48],
   [-2,-24,-49],
   [-2,-24,-50],
   [-47,4,46,48,49,50],
   [-47,22,46,48,49,50],
   [-4,-22,-46],
   [-4,-22,-48],
   [-4,-22,-49],
   [-4,-22,-50],
   [-48,6,46,47,49,50],
   [-48,20,46,47,49,50],
   [-6,-20,-46],
   [-6,-20,-47],
   [-6,-20,-49],
   [-6,-20,-50],
   [-49,8,46,47,48,50]]

private def chunk6 : List (List Int) :=
  [[-49,18,46,47,48,50],
   [-8,-18,-46],
   [-8,-18,-47],
   [-8,-18,-48],
   [-8,-18,-50],
   [-50,10,46,47,48,49],
   [-50,16,46,47,48,49],
   [-10,-16,-46],
   [-10,-16,-47],
   [-10,-16,-48],
   [-10,-16,-49],
   [-51,1],
   [-51,25],
   [51,-1,-25],
   [-52,3],
   [-52,23],
   [52,-3,-23],
   [-53,5],
   [-53,21],
   [53,-5,-21],
   [-54,7],
   [-54,19],
   [54,-7,-19],
   [-55,9]]

private def chunk7 : List (List Int) :=
  [[-55,17],
   [55,-9,-17],
   [-56,11],
   [-56,15],
   [56,-11,-15],
   [-51,2,52,53,54,55,56],
   [-51,26,52,53,54,55,56],
   [-2,-26,-52],
   [-2,-26,-53],
   [-2,-26,-54],
   [-2,-26,-55],
   [-2,-26,-56],
   [-52,4,51,53,54,55,56],
   [-52,24,51,53,54,55,56],
   [-4,-24,-51],
   [-4,-24,-53],
   [-4,-24,-54],
   [-4,-24,-55],
   [-4,-24,-56],
   [-53,6,51,52,54,55,56],
   [-53,22,51,52,54,55,56],
   [-6,-22,-51],
   [-6,-22,-52],
   [-6,-22,-54]]

private def chunk8 : List (List Int) :=
  [[-6,-22,-55],
   [-6,-22,-56],
   [-54,8,51,52,53,55,56],
   [-54,20,51,52,53,55,56],
   [-8,-20,-51],
   [-8,-20,-52],
   [-8,-20,-53],
   [-8,-20,-55],
   [-8,-20,-56],
   [-55,10,51,52,53,54,56],
   [-55,18,51,52,53,54,56],
   [-10,-18,-51],
   [-10,-18,-52],
   [-10,-18,-53],
   [-10,-18,-54],
   [-10,-18,-56],
   [-56,12,51,52,53,54,55],
   [-56,16,51,52,53,54,55],
   [-12,-16,-51],
   [-12,-16,-52],
   [-12,-16,-53],
   [-12,-16,-54],
   [-12,-16,-55],
   [-57,1]]

private def chunk9 : List (List Int) :=
  [[-57,27],
   [57,-1,-27],
   [-58,3],
   [-58,25],
   [58,-3,-25],
   [-59,5],
   [-59,23],
   [59,-5,-23],
   [-60,7],
   [-60,21],
   [60,-7,-21],
   [-61,9],
   [-61,19],
   [61,-9,-19],
   [-62,11],
   [-62,17],
   [62,-11,-17],
   [-63,13],
   [-63,15],
   [63,-13,-15],
   [-57,2,58,59,60,61,62,63],
   [-57,28,58,59,60,61,62,63],
   [-2,-28,-58],
   [-2,-28,-59]]

private def chunk10 : List (List Int) :=
  [[-2,-28,-60],
   [-2,-28,-61],
   [-2,-28,-62],
   [-2,-28,-63],
   [-58,4,57,59,60,61,62,63],
   [-58,26,57,59,60,61,62,63],
   [-4,-26,-57],
   [-4,-26,-59],
   [-4,-26,-60],
   [-4,-26,-61],
   [-4,-26,-62],
   [-4,-26,-63],
   [-59,6,57,58,60,61,62,63],
   [-59,24,57,58,60,61,62,63],
   [-6,-24,-57],
   [-6,-24,-58],
   [-6,-24,-60],
   [-6,-24,-61],
   [-6,-24,-62],
   [-6,-24,-63],
   [-60,8,57,58,59,61,62,63],
   [-60,22,57,58,59,61,62,63],
   [-8,-22,-57],
   [-8,-22,-58]]

private def chunk11 : List (List Int) :=
  [[-8,-22,-59],
   [-8,-22,-61],
   [-8,-22,-62],
   [-8,-22,-63],
   [-61,10,57,58,59,60,62,63],
   [-61,20,57,58,59,60,62,63],
   [-10,-20,-57],
   [-10,-20,-58],
   [-10,-20,-59],
   [-10,-20,-60],
   [-10,-20,-62],
   [-10,-20,-63],
   [-62,12,57,58,59,60,61,63],
   [-62,18,57,58,59,60,61,63],
   [-12,-18,-57],
   [-12,-18,-58],
   [-12,-18,-59],
   [-12,-18,-60],
   [-12,-18,-61],
   [-12,-18,-63],
   [-63,14,57,58,59,60,61,62],
   [-63,16,57,58,59,60,61,62],
   [-14,-16,-57],
   [-14,-16,-58]]

private def chunk12 : List (List Int) :=
  [[-14,-16,-59],
   [-14,-16,-60],
   [-14,-16,-61],
   [-14,-16,-62],
   [-64,3],
   [-64,27],
   [64,-3,-27],
   [-65,5],
   [-65,25],
   [65,-5,-25],
   [-66,7],
   [-66,23],
   [66,-7,-23],
   [-67,9],
   [-67,21],
   [67,-9,-21],
   [-68,11],
   [-68,19],
   [68,-11,-19],
   [-69,13],
   [-69,17],
   [69,-13,-17],
   [-64,4,65,66,67,68,69],
   [-64,28,65,66,67,68,69]]

private def chunk13 : List (List Int) :=
  [[-4,-28,-65],
   [-4,-28,-66],
   [-4,-28,-67],
   [-4,-28,-68],
   [-4,-28,-69],
   [-65,6,64,66,67,68,69],
   [-65,26,64,66,67,68,69],
   [-6,-26,-64],
   [-6,-26,-66],
   [-6,-26,-67],
   [-6,-26,-68],
   [-6,-26,-69],
   [-66,8,64,65,67,68,69],
   [-66,24,64,65,67,68,69],
   [-8,-24,-64],
   [-8,-24,-65],
   [-8,-24,-67],
   [-8,-24,-68],
   [-8,-24,-69],
   [-67,10,64,65,66,68,69],
   [-67,22,64,65,66,68,69],
   [-10,-22,-64],
   [-10,-22,-65],
   [-10,-22,-66]]

private def chunk14 : List (List Int) :=
  [[-10,-22,-68],
   [-10,-22,-69],
   [-68,12,64,65,66,67,69],
   [-68,20,64,65,66,67,69],
   [-12,-20,-64],
   [-12,-20,-65],
   [-12,-20,-66],
   [-12,-20,-67],
   [-12,-20,-69],
   [-69,14,64,65,66,67,68],
   [-69,18,64,65,66,67,68],
   [-14,-18,-64],
   [-14,-18,-65],
   [-14,-18,-66],
   [-14,-18,-67],
   [-14,-18,-68],
   [-70,5],
   [-70,27],
   [70,-5,-27],
   [-71,7],
   [-71,25],
   [71,-7,-25],
   [-72,9],
   [-72,23]]

private def chunk15 : List (List Int) :=
  [[72,-9,-23],
   [-73,11],
   [-73,21],
   [73,-11,-21],
   [-74,13],
   [-74,19],
   [74,-13,-19],
   [-70,6,71,72,73,74],
   [-70,28,71,72,73,74],
   [-6,-28,-71],
   [-6,-28,-72],
   [-6,-28,-73],
   [-6,-28,-74],
   [-71,8,70,72,73,74],
   [-71,26,70,72,73,74],
   [-8,-26,-70],
   [-8,-26,-72],
   [-8,-26,-73],
   [-8,-26,-74],
   [-72,10,70,71,73,74],
   [-72,24,70,71,73,74],
   [-10,-24,-70],
   [-10,-24,-71],
   [-10,-24,-73]]

private def chunk16 : List (List Int) :=
  [[-10,-24,-74],
   [-73,12,70,71,72,74],
   [-73,22,70,71,72,74],
   [-12,-22,-70],
   [-12,-22,-71],
   [-12,-22,-72],
   [-12,-22,-74],
   [-74,14,70,71,72,73],
   [-74,20,70,71,72,73],
   [-14,-20,-70],
   [-14,-20,-71],
   [-14,-20,-72],
   [-14,-20,-73],
   [-75,7],
   [-75,27],
   [75,-7,-27],
   [-76,9],
   [-76,25],
   [76,-9,-25],
   [-77,11],
   [-77,23],
   [77,-11,-23],
   [-78,13],
   [-78,21]]

private def chunk17 : List (List Int) :=
  [[78,-13,-21],
   [-75,8,76,77,78],
   [-75,28,76,77,78],
   [-8,-28,-76],
   [-8,-28,-77],
   [-8,-28,-78],
   [-76,10,75,77,78],
   [-76,26,75,77,78],
   [-10,-26,-75],
   [-10,-26,-77],
   [-10,-26,-78],
   [-77,12,75,76,78],
   [-77,24,75,76,78],
   [-12,-24,-75],
   [-12,-24,-76],
   [-12,-24,-78],
   [-78,14,75,76,77],
   [-78,22,75,76,77],
   [-14,-22,-75],
   [-14,-22,-76],
   [-14,-22,-77],
   [-79,9],
   [-79,27],
   [79,-9,-27]]

private def chunk18 : List (List Int) :=
  [[-80,11],
   [-80,25],
   [80,-11,-25],
   [-81,13],
   [-81,23],
   [81,-13,-23],
   [-79,10,80,81],
   [-79,28,80,81],
   [-10,-28,-80],
   [-10,-28,-81],
   [-80,12,79,81],
   [-80,26,79,81],
   [-12,-26,-79],
   [-12,-26,-81],
   [-81,14,79,80],
   [-81,24,79,80],
   [-14,-24,-79],
   [-14,-24,-80],
   [-82,11],
   [-82,27],
   [82,-11,-27],
   [-83,13],
   [-83,25],
   [83,-13,-25]]

private def chunk19 : List (List Int) :=
  [[-82,12,83],
   [-82,28,83],
   [-12,-28,-83],
   [-83,14,82],
   [-83,26,82],
   [-14,-26,-82],
   [-84,13],
   [-84,27],
   [84,-13,-27],
   [-84,14],
   [-84,28]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-2] := hm 0 19 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-14] := hm 1 13 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,30,31,32,33,34,35] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-15] := hm 1 18 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-17] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-3,-15] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-38] := hm 2 5 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-37] := hm 2 8 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-19] := hm 2 11 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5,-15] := hm 2 17 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-40] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-41] := hm 2 21 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-39] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-40] := hm 3 5 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-21] := hm 3 8 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-7,-15] := hm 3 17 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-43] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-44] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-45] := hm 3 22 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-42] := hm 4 11 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-43] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-44] := hm 4 13 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-23] := hm 4 16 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-9,-15] := hm 5 4 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-47] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-48] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-49] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-50] := hm 5 10 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-46] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-47] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-48] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-49] := hm 6 10 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-25] := hm 6 13 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-11,-15] := hm 7 4 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-52] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-53] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-54] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-55] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-56] := hm 7 11 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-51] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-52] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-53] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-54] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-55] := hm 8 22 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-27] := hm 9 1 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-13,-15] := hm 9 19 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-58] := hm 9 22 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-59] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-60] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-61] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-62] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-63] := hm 10 3 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h10 hm _s0 v0

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h16 hm _s0 v0

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h20 hm v0 _s0

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h38 hm v0 _s0

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,31,32,33,34] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 28 := fun arg => h472 hm arg
  have _s1 : ¬p 34 := fun arg => h473 hm arg
  exact h40 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h468 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h470 hm arg)
  exact h43 hm v0 _s0 _s1

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h468 hm arg)
  exact h48 hm v0 _s0 v1

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h470 hm arg)
  exact h51 hm v0 v1 _s0

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h54 hm _s0 v0 v1

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-37] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h468 hm arg)
  exact h60 hm v0 _s0 v1

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h470 hm arg)
  exact h66 hm v0 v1 _s0

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h69 hm _s0 v0 v1

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h70 hm _s0 v0 v1

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-39] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h468 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h470 hm arg)
  exact h90 hm v0 v1 _s0

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-43] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h468 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h470 hm arg)
  exact h125 hm v0 v1 _s0

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-46] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h152 hm v0 _s0 v1

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-47] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h153 hm v0 _s0 v1

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-48] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-49] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h468 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h470 hm arg)
  exact h173 hm v0 v1 _s0

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h176 hm _s0 v0 v1

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-51] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h211 hm v0 _s0 v1

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-52] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h212 hm v0 _s0 v1

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-53] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h213 hm v0 _s0 v1

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-54] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h214 hm v0 _s0 v1

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-55] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h215 hm v0 _s0 v1

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h468 hm arg)
  have _s1 : p 26 := Classical.byContradiction (fun arg => h471 hm arg)
  exact h218 hm v0 _s0 _s1

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h469 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h470 hm arg)
  exact h236 hm v0 _s0 _s1

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h239 hm _s0 _s1 v0

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h240 hm _s0 _s1 v0

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h241 hm _s0 _s1 v0

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h242 hm _s0 _s1 v0

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h243 hm _s0 _s1 v0

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  have _s2 : p 62 := Classical.byContradiction (fun arg => h517 hm arg)
  exact h244 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h523 hm)

theorem decoded : (numeric data).relabel (decode 6 6) = specification 6 6 [] := by rfl

theorem covered : (specification 6 6 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 6) unsat

#print axioms covered

end Green28R06.Pair06x06

