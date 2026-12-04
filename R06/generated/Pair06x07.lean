import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x07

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
   [-30,29],
   [16],
   [30],
   [-31,1],
   [-31,-2],
   [31,-1,2],
   [-32,3],
   [-32,-4]]

private def chunk1 : List (List Int) :=
  [[32,-3,4],
   [-33,5],
   [-33,-6],
   [33,-5,6],
   [-34,7],
   [-34,-8],
   [34,-7,8],
   [-35,9],
   [-35,-10],
   [35,-9,10],
   [-36,11],
   [-36,-12],
   [36,-11,12],
   [-37,13],
   [-37,-14],
   [37,-13,14],
   [31,32,33,34,35,36,37],
   [-38,1],
   [-38,15],
   [38,-1,-15],
   [-38,2],
   [-38,16],
   [-39,1],
   [-39,17]]

private def chunk2 : List (List Int) :=
  [[39,-1,-17],
   [-40,3],
   [-40,15],
   [40,-3,-15],
   [-39,2,40],
   [-39,18,40],
   [-2,-18,-40],
   [-40,4,39],
   [-40,16,39],
   [-4,-16,-39],
   [-41,1],
   [-41,19],
   [41,-1,-19],
   [-42,3],
   [-42,17],
   [42,-3,-17],
   [-43,5],
   [-43,15],
   [43,-5,-15],
   [-41,2,42,43],
   [-41,20,42,43],
   [-2,-20,-42],
   [-2,-20,-43],
   [-42,4,41,43]]

private def chunk3 : List (List Int) :=
  [[-42,18,41,43],
   [-4,-18,-41],
   [-4,-18,-43],
   [-43,6,41,42],
   [-43,16,41,42],
   [-6,-16,-41],
   [-6,-16,-42],
   [-44,1],
   [-44,21],
   [44,-1,-21],
   [-45,3],
   [-45,19],
   [45,-3,-19],
   [-46,5],
   [-46,17],
   [46,-5,-17],
   [-47,7],
   [-47,15],
   [47,-7,-15],
   [-44,2,45,46,47],
   [-44,22,45,46,47],
   [-2,-22,-45],
   [-2,-22,-46],
   [-2,-22,-47]]

private def chunk4 : List (List Int) :=
  [[-45,4,44,46,47],
   [-45,20,44,46,47],
   [-4,-20,-44],
   [-4,-20,-46],
   [-4,-20,-47],
   [-46,6,44,45,47],
   [-46,18,44,45,47],
   [-6,-18,-44],
   [-6,-18,-45],
   [-6,-18,-47],
   [-47,8,44,45,46],
   [-47,16,44,45,46],
   [-8,-16,-44],
   [-8,-16,-45],
   [-8,-16,-46],
   [-48,1],
   [-48,23],
   [48,-1,-23],
   [-49,3],
   [-49,21],
   [49,-3,-21],
   [-50,5],
   [-50,19],
   [50,-5,-19]]

private def chunk5 : List (List Int) :=
  [[-51,7],
   [-51,17],
   [51,-7,-17],
   [-52,9],
   [-52,15],
   [52,-9,-15],
   [-48,2,49,50,51,52],
   [-48,24,49,50,51,52],
   [-2,-24,-49],
   [-2,-24,-50],
   [-2,-24,-51],
   [-2,-24,-52],
   [-49,4,48,50,51,52],
   [-49,22,48,50,51,52],
   [-4,-22,-48],
   [-4,-22,-50],
   [-4,-22,-51],
   [-4,-22,-52],
   [-50,6,48,49,51,52],
   [-50,20,48,49,51,52],
   [-6,-20,-48],
   [-6,-20,-49],
   [-6,-20,-51],
   [-6,-20,-52]]

private def chunk6 : List (List Int) :=
  [[-51,8,48,49,50,52],
   [-51,18,48,49,50,52],
   [-8,-18,-48],
   [-8,-18,-49],
   [-8,-18,-50],
   [-8,-18,-52],
   [-52,10,48,49,50,51],
   [-52,16,48,49,50,51],
   [-10,-16,-48],
   [-10,-16,-49],
   [-10,-16,-50],
   [-10,-16,-51],
   [-53,1],
   [-53,25],
   [53,-1,-25],
   [-54,3],
   [-54,23],
   [54,-3,-23],
   [-55,5],
   [-55,21],
   [55,-5,-21],
   [-56,7],
   [-56,19],
   [56,-7,-19]]

private def chunk7 : List (List Int) :=
  [[-57,9],
   [-57,17],
   [57,-9,-17],
   [-58,11],
   [-58,15],
   [58,-11,-15],
   [-53,2,54,55,56,57,58],
   [-53,26,54,55,56,57,58],
   [-2,-26,-54],
   [-2,-26,-55],
   [-2,-26,-56],
   [-2,-26,-57],
   [-2,-26,-58],
   [-54,4,53,55,56,57,58],
   [-54,24,53,55,56,57,58],
   [-4,-24,-53],
   [-4,-24,-55],
   [-4,-24,-56],
   [-4,-24,-57],
   [-4,-24,-58],
   [-55,6,53,54,56,57,58],
   [-55,22,53,54,56,57,58],
   [-6,-22,-53],
   [-6,-22,-54]]

private def chunk8 : List (List Int) :=
  [[-6,-22,-56],
   [-6,-22,-57],
   [-6,-22,-58],
   [-56,8,53,54,55,57,58],
   [-56,20,53,54,55,57,58],
   [-8,-20,-53],
   [-8,-20,-54],
   [-8,-20,-55],
   [-8,-20,-57],
   [-8,-20,-58],
   [-57,10,53,54,55,56,58],
   [-57,18,53,54,55,56,58],
   [-10,-18,-53],
   [-10,-18,-54],
   [-10,-18,-55],
   [-10,-18,-56],
   [-10,-18,-58],
   [-58,12,53,54,55,56,57],
   [-58,16,53,54,55,56,57],
   [-12,-16,-53],
   [-12,-16,-54],
   [-12,-16,-55],
   [-12,-16,-56],
   [-12,-16,-57]]

private def chunk9 : List (List Int) :=
  [[-59,1],
   [-59,27],
   [59,-1,-27],
   [-60,3],
   [-60,25],
   [60,-3,-25],
   [-61,5],
   [-61,23],
   [61,-5,-23],
   [-62,7],
   [-62,21],
   [62,-7,-21],
   [-63,9],
   [-63,19],
   [63,-9,-19],
   [-64,11],
   [-64,17],
   [64,-11,-17],
   [-65,13],
   [-65,15],
   [65,-13,-15],
   [-59,2,60,61,62,63,64,65],
   [-59,28,60,61,62,63,64,65],
   [-2,-28,-60]]

private def chunk10 : List (List Int) :=
  [[-2,-28,-61],
   [-2,-28,-62],
   [-2,-28,-63],
   [-2,-28,-64],
   [-2,-28,-65],
   [-60,4,59,61,62,63,64,65],
   [-60,26,59,61,62,63,64,65],
   [-4,-26,-59],
   [-4,-26,-61],
   [-4,-26,-62],
   [-4,-26,-63],
   [-4,-26,-64],
   [-4,-26,-65],
   [-61,6,59,60,62,63,64,65],
   [-61,24,59,60,62,63,64,65],
   [-6,-24,-59],
   [-6,-24,-60],
   [-6,-24,-62],
   [-6,-24,-63],
   [-6,-24,-64],
   [-6,-24,-65],
   [-62,8,59,60,61,63,64,65],
   [-62,22,59,60,61,63,64,65],
   [-8,-22,-59]]

private def chunk11 : List (List Int) :=
  [[-8,-22,-60],
   [-8,-22,-61],
   [-8,-22,-63],
   [-8,-22,-64],
   [-8,-22,-65],
   [-63,10,59,60,61,62,64,65],
   [-63,20,59,60,61,62,64,65],
   [-10,-20,-59],
   [-10,-20,-60],
   [-10,-20,-61],
   [-10,-20,-62],
   [-10,-20,-64],
   [-10,-20,-65],
   [-64,12,59,60,61,62,63,65],
   [-64,18,59,60,61,62,63,65],
   [-12,-18,-59],
   [-12,-18,-60],
   [-12,-18,-61],
   [-12,-18,-62],
   [-12,-18,-63],
   [-12,-18,-65],
   [-65,14,59,60,61,62,63,64],
   [-65,16,59,60,61,62,63,64],
   [-14,-16,-59]]

private def chunk12 : List (List Int) :=
  [[-14,-16,-60],
   [-14,-16,-61],
   [-14,-16,-62],
   [-14,-16,-63],
   [-14,-16,-64],
   [-66,1],
   [-66,29],
   [66,-1,-29],
   [-67,3],
   [-67,27],
   [67,-3,-27],
   [-68,5],
   [-68,25],
   [68,-5,-25],
   [-69,7],
   [-69,23],
   [69,-7,-23],
   [-70,9],
   [-70,21],
   [70,-9,-21],
   [-71,11],
   [-71,19],
   [71,-11,-19],
   [-72,13]]

private def chunk13 : List (List Int) :=
  [[-72,17],
   [72,-13,-17],
   [-66,2,67,68,69,70,71,72],
   [-66,30,67,68,69,70,71,72],
   [-2,-30,-67],
   [-2,-30,-68],
   [-2,-30,-69],
   [-2,-30,-70],
   [-2,-30,-71],
   [-2,-30,-72],
   [-67,4,66,68,69,70,71,72],
   [-67,28,66,68,69,70,71,72],
   [-4,-28,-66],
   [-4,-28,-68],
   [-4,-28,-69],
   [-4,-28,-70],
   [-4,-28,-71],
   [-4,-28,-72],
   [-68,6,66,67,69,70,71,72],
   [-68,26,66,67,69,70,71,72],
   [-6,-26,-66],
   [-6,-26,-67],
   [-6,-26,-69],
   [-6,-26,-70]]

private def chunk14 : List (List Int) :=
  [[-6,-26,-71],
   [-6,-26,-72],
   [-69,8,66,67,68,70,71,72],
   [-69,24,66,67,68,70,71,72],
   [-8,-24,-66],
   [-8,-24,-67],
   [-8,-24,-68],
   [-8,-24,-70],
   [-8,-24,-71],
   [-8,-24,-72],
   [-70,10,66,67,68,69,71,72],
   [-70,22,66,67,68,69,71,72],
   [-10,-22,-66],
   [-10,-22,-67],
   [-10,-22,-68],
   [-10,-22,-69],
   [-10,-22,-71],
   [-10,-22,-72],
   [-71,12,66,67,68,69,70,72],
   [-71,20,66,67,68,69,70,72],
   [-12,-20,-66],
   [-12,-20,-67],
   [-12,-20,-68],
   [-12,-20,-69]]

private def chunk15 : List (List Int) :=
  [[-12,-20,-70],
   [-12,-20,-72],
   [-72,14,66,67,68,69,70,71],
   [-72,18,66,67,68,69,70,71],
   [-14,-18,-66],
   [-14,-18,-67],
   [-14,-18,-68],
   [-14,-18,-69],
   [-14,-18,-70],
   [-14,-18,-71],
   [-73,3],
   [-73,29],
   [73,-3,-29],
   [-74,5],
   [-74,27],
   [74,-5,-27],
   [-75,7],
   [-75,25],
   [75,-7,-25],
   [-76,9],
   [-76,23],
   [76,-9,-23],
   [-77,11],
   [-77,21]]

private def chunk16 : List (List Int) :=
  [[77,-11,-21],
   [-78,13],
   [-78,19],
   [78,-13,-19],
   [-73,4,74,75,76,77,78],
   [-73,30,74,75,76,77,78],
   [-4,-30,-74],
   [-4,-30,-75],
   [-4,-30,-76],
   [-4,-30,-77],
   [-4,-30,-78],
   [-74,6,73,75,76,77,78],
   [-74,28,73,75,76,77,78],
   [-6,-28,-73],
   [-6,-28,-75],
   [-6,-28,-76],
   [-6,-28,-77],
   [-6,-28,-78],
   [-75,8,73,74,76,77,78],
   [-75,26,73,74,76,77,78],
   [-8,-26,-73],
   [-8,-26,-74],
   [-8,-26,-76],
   [-8,-26,-77]]

private def chunk17 : List (List Int) :=
  [[-8,-26,-78],
   [-76,10,73,74,75,77,78],
   [-76,24,73,74,75,77,78],
   [-10,-24,-73],
   [-10,-24,-74],
   [-10,-24,-75],
   [-10,-24,-77],
   [-10,-24,-78],
   [-77,12,73,74,75,76,78],
   [-77,22,73,74,75,76,78],
   [-12,-22,-73],
   [-12,-22,-74],
   [-12,-22,-75],
   [-12,-22,-76],
   [-12,-22,-78],
   [-78,14,73,74,75,76,77],
   [-78,20,73,74,75,76,77],
   [-14,-20,-73],
   [-14,-20,-74],
   [-14,-20,-75],
   [-14,-20,-76],
   [-14,-20,-77],
   [-79,5],
   [-79,29]]

private def chunk18 : List (List Int) :=
  [[79,-5,-29],
   [-80,7],
   [-80,27],
   [80,-7,-27],
   [-81,9],
   [-81,25],
   [81,-9,-25],
   [-82,11],
   [-82,23],
   [82,-11,-23],
   [-83,13],
   [-83,21],
   [83,-13,-21],
   [-79,6,80,81,82,83],
   [-79,30,80,81,82,83],
   [-6,-30,-80],
   [-6,-30,-81],
   [-6,-30,-82],
   [-6,-30,-83],
   [-80,8,79,81,82,83],
   [-80,28,79,81,82,83],
   [-8,-28,-79],
   [-8,-28,-81],
   [-8,-28,-82]]

private def chunk19 : List (List Int) :=
  [[-8,-28,-83],
   [-81,10,79,80,82,83],
   [-81,26,79,80,82,83],
   [-10,-26,-79],
   [-10,-26,-80],
   [-10,-26,-82],
   [-10,-26,-83],
   [-82,12,79,80,81,83],
   [-82,24,79,80,81,83],
   [-12,-24,-79],
   [-12,-24,-80],
   [-12,-24,-81],
   [-12,-24,-83],
   [-83,14,79,80,81,82],
   [-83,22,79,80,81,82],
   [-14,-22,-79],
   [-14,-22,-80],
   [-14,-22,-81],
   [-14,-22,-82],
   [-84,7],
   [-84,29],
   [84,-7,-29],
   [-85,9],
   [-85,27]]

private def chunk20 : List (List Int) :=
  [[85,-9,-27],
   [-86,11],
   [-86,25],
   [86,-11,-25],
   [-87,13],
   [-87,23],
   [87,-13,-23],
   [-84,8,85,86,87],
   [-84,30,85,86,87],
   [-8,-30,-85],
   [-8,-30,-86],
   [-8,-30,-87],
   [-85,10,84,86,87],
   [-85,28,84,86,87],
   [-10,-28,-84],
   [-10,-28,-86],
   [-10,-28,-87],
   [-86,12,84,85,87],
   [-86,26,84,85,87],
   [-12,-26,-84],
   [-12,-26,-85],
   [-12,-26,-87],
   [-87,14,84,85,86],
   [-87,24,84,85,86]]

private def chunk21 : List (List Int) :=
  [[-14,-24,-84],
   [-14,-24,-85],
   [-14,-24,-86],
   [-88,9],
   [-88,29],
   [88,-9,-29],
   [-89,11],
   [-89,27],
   [89,-11,-27],
   [-90,13],
   [-90,25],
   [90,-13,-25],
   [-88,10,89,90],
   [-88,30,89,90],
   [-10,-30,-89],
   [-10,-30,-90],
   [-89,12,88,90],
   [-89,28,88,90],
   [-12,-28,-88],
   [-12,-28,-90],
   [-90,14,88,89],
   [-90,26,88,89],
   [-14,-26,-88],
   [-14,-26,-89]]

private def chunk22 : List (List Int) :=
  [[-91,11],
   [-91,29],
   [91,-11,-29],
   [-92,13],
   [-92,27],
   [92,-13,-27],
   [-91,12,92],
   [-91,30,92],
   [-12,-30,-92],
   [-92,14,91],
   [-92,28,91],
   [-14,-28,-91],
   [-93,13],
   [-93,29],
   [93,-13,-29],
   [-93,14],
   [-93,30]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-2] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,3] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-4] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-3,4] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,5] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-6] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,7] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-8] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,9] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-10] := hm 1 8 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,11] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-12] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-14] := hm 1 14 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,32,33,34,35,36,37] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-15] := hm 1 19 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,17] := hm 1 23 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-17] := hm 2 0 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,3] := hm 2 1 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3,-15] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-40] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,4,39] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-39] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,19] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-19] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,17] := hm 2 14 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5,-15] := hm 2 18 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-42] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-43] := hm 2 22 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,6,41,42] := hm 3 3 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-41] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-42] := hm 3 6 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,21] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-21] := hm 3 9 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,19] := hm 3 11 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,17] := hm 3 14 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-7,-15] := hm 3 18 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-45] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-46] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-47] := hm 3 23 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,8,44,45,46] := hm 4 10 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-44] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-45] := hm 4 13 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-46] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,23] := hm 4 16 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-23] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,21] := hm 4 19 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,19] := hm 4 22 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,17] := hm 5 1 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-9,-15] := hm 5 5 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-49] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-50] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-51] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-52] := hm 5 11 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,10,48,49,50,51] := hm 6 6 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-48] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-49] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-50] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-51] := hm 6 11 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-25] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,3] := hm 6 15 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,21] := hm 6 19 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,19] := hm 6 22 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,17] := hm 7 1 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,11] := hm 7 3 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-11,-15] := hm 7 5 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,26,54,55,56,57,58] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-54] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-55] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-56] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-57] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 7 12 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-53] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-54] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-55] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-56] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-57] := hm 8 23 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-27] := hm 9 2 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-3,-25] := hm 9 5 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-5,-23] := hm 9 8 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-21] := hm 9 11 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-9,-19] := hm 9 14 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-13,-15] := hm 9 20 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-60] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-61] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-62] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-63] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-64] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 10 4 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-65] := hm 10 12 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-65] := hm 10 20 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-65] := hm 11 4 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-65] := hm 11 12 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-65] := hm 11 20 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-59] := hm 11 23 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-60] := hm 12 0 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-61] := hm 12 1 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-62] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-63] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-64] := hm 12 4 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-1,-29] := hm 12 7 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,27] := hm 12 9 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-5,-25] := hm 12 13 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-7,-23] := hm 12 16 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-9,-21] := hm 12 19 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-11,-19] := hm 12 22 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-13,-17] := hm 13 1 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-68] := hm 13 5 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-69] := hm 13 6 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-70] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-71] := hm 13 8 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 13 9 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-66] := hm 13 20 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-66] := hm 14 4 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-66] := hm 14 12 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-66] := hm 14 20 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,3] := hm 15 10 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-3,-29] := hm 15 12 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,27] := hm 15 14 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,25] := hm 15 17 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,23] := hm 15 20 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-9,-23] := hm 15 21 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,11] := hm 15 22 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,19] := hm 16 2 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-13,-19] := hm 16 3 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,74,75,76,77,78] := hm 16 4 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-75] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-76] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-77] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-78] := hm 16 10 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,73,74,76,77,78] := hm 16 18 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,26,73,74,76,77,78] := hm 16 19 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,73,74,75,77,78] := hm 17 1 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,24,73,74,75,77,78] := hm 17 2 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,12,73,74,75,76,78] := hm 17 8 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,22,73,74,75,76,78] := hm 17 9 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,20,73,74,75,76,77] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-73] := hm 17 17 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-75] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-76] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-77] := hm 17 21 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-5,-29] := hm 18 0 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,27] := hm 18 2 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-9,-25] := hm 18 6 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,11] := hm 18 7 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,21] := hm 18 11 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-13,-21] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,6,80,81,82,83] := hm 18 13 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-81] := hm 18 16 _ rfl

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-82] := hm 18 17 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-83] := hm 18 18 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,10,79,80,82,83] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,26,79,80,82,83] := hm 19 2 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,12,79,80,81,83] := hm 19 7 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,24,79,80,81,83] := hm 19 8 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,22,79,80,81,82] := hm 19 14 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-79] := hm 19 15 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-81] := hm 19 17 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-82] := hm 19 18 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-7,-29] := hm 19 21 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,27] := hm 19 23 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,11] := hm 20 1 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,23] := hm 20 5 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-13,-23] := hm 20 6 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,8,85,86,87] := hm 20 7 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-86] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-87] := hm 20 11 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,12,84,85,87] := hm 20 17 _ rfl

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,26,84,85,87] := hm 20 18 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,24,84,85,86] := hm 20 23 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-84] := hm 21 0 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-86] := hm 21 2 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,9] := hm 21 3 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-9,-29] := hm 21 5 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,27] := hm 21 7 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,25] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-13,-25] := hm 21 11 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,10,89,90] := hm 21 12 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-90] := hm 21 15 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,26,88,89] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-88] := hm 21 22 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,11] := hm 22 0 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-11,-29] := hm 22 2 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,27] := hm 22 4 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,12,92] := hm 22 6 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-13,-29] := hm 22 14 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h10 hm _s0 v0

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h17 hm _s0 v0

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h21 hm v0 _s0

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h39 hm v0 _s0

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,33,34,35,36] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 30 := fun arg => h550 hm arg
  have _s1 : ¬p 36 := fun arg => h551 hm arg
  exact h41 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h546 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h548 hm arg)
  exact h44 hm v0 _s0 _s1

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h49 hm v0 _s0 v1

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h548 hm arg)
  exact h52 hm v0 v1 _s0

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h55 hm _s0 v0 v1

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-39] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h58 hm v0 _s0 v1

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h61 hm v0 _s0 v1

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h548 hm arg)
  exact h67 hm v0 v1 _s0

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h70 hm _s0 v0 v1

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h71 hm _s0 v0 v1

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-41] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h82 hm v0 _s0 v1

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h548 hm arg)
  exact h91 hm v0 v1 _s0

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-45] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-46] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h548 hm arg)
  exact h126 hm v0 v1 _s0

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-48] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h153 hm v0 _s0 v1

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-49] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-50] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-51] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h548 hm arg)
  exact h174 hm v0 v1 _s0

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-53] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h212 hm v0 _s0 v1

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-54] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h213 hm v0 _s0 v1

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-55] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h214 hm v0 _s0 v1

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-56] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h215 hm v0 _s0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-57] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h547 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h548 hm arg)
  exact h237 hm v0 _s0 _s1

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h240 hm _s0 v0 v1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 64 := Classical.byContradiction (fun arg => h595 hm arg)
  exact h245 hm _s0 v0 _s1

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h595 hm arg)
  exact h253 hm v0 v1 _s0

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h595 hm arg)
  exact h261 hm v0 v1 _s0

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h595 hm arg)
  exact h269 hm v0 v1 _s0

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h595 hm arg)
  exact h277 hm v0 v1 _s0

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h595 hm arg)
  exact h285 hm v0 v1 _s0

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h288 hm _s0 _s1 v0

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 58 := fun arg => h607 hm arg
  exact h594 hm _s0 v0

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h289 hm _s0 _s1 v0

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h290 hm _s0 _s1 v0

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h291 hm _s0 _s1 v0

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h292 hm _s0 _s1 v0

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h293 hm _s0 _s1 v0

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h546 hm arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h296 hm v0 _s0 _s1

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h608 hm arg
  exact h298 hm v0 _s0

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-17] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h547 hm arg)
  exact h314 hm v0 _s0 v1

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h318 hm _s0 _s1 v0

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h319 hm _s0 _s1 v0

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h320 hm _s0 _s1 v0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h321 hm _s0 _s1 v0

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h322 hm _s0 _s1 v0

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 71 := fun arg => h621 hm arg
  exact h616 hm _s0 v0

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h622 hm arg
  exact h11 hm v0 _s0

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h622 hm arg
  exact h48 hm v0 _s0

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h622 hm arg
  exact h63 hm v0 _s0

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h622 hm arg
  exact h87 hm v0 _s0

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h622 hm arg
  exact h122 hm v0 _s0

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h622 hm arg
  exact h170 hm v0 _s0

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26] := by
  intro v0 v1
  have _s0 : p 65 := Classical.byContradiction (fun arg => h614 hm arg)
  exact h333 hm v0 v1 _s0

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24] := by
  intro v0 v1
  have _s0 : p 65 := Classical.byContradiction (fun arg => h614 hm arg)
  exact h341 hm v0 v1 _s0

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22] := by
  intro v0 v1
  have _s0 : p 65 := Classical.byContradiction (fun arg => h614 hm arg)
  exact h349 hm v0 v1 _s0

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20] := by
  intro v0 v1
  have _s0 : p 65 := Classical.byContradiction (fun arg => h614 hm arg)
  exact h357 hm v0 v1 _s0

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-3] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h373 hm v0 v1 _s0

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h608 hm arg
  exact h375 hm v0 _s0

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-19] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h547 hm arg)
  exact h388 hm v0 _s0 v1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,75,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h634 hm arg
  exact h389 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-75] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h392 hm v0 _s0 v1

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-76] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h393 hm v0 _s0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-77] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h394 hm v0 _s0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-78] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h395 hm v0 _s0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,73,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h634 hm arg
  exact h403 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,26,73,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h634 hm arg
  exact h404 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,73,75,77,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h634 hm arg
  exact h410 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,24,73,75,77,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h634 hm arg
  exact h411 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,12,73,75,76,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h634 hm arg
  exact h417 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,22,73,75,76,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h634 hm arg
  exact h418 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,20,73,75,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h634 hm arg
  exact h425 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-73] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-75] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-76] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h429 hm _s0 v0 v1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-77] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h430 hm _s0 v0 v1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-5] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h433 hm v0 v1 _s0

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h608 hm arg
  exact h435 hm v0 _s0

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-21] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h547 hm arg)
  exact h445 hm v0 _s0 v1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,6,81,82,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h653 hm arg
  exact h446 hm v0 v1 _s0 v2 v3 v4

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-81] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h449 hm v0 _s0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-82] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h450 hm v0 _s0 v1

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-83] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h451 hm v0 _s0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,10,79,82,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h653 hm arg
  exact h458 hm v0 v1 v2 _s0 v3 v4

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,26,79,82,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h653 hm arg
  exact h459 hm v0 v1 v2 _s0 v3 v4

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,12,79,81,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h653 hm arg
  exact h464 hm v0 v1 v2 _s0 v3 v4

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,24,79,81,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h653 hm arg
  exact h465 hm v0 v1 v2 _s0 v3 v4

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,22,79,81,82] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h653 hm arg
  exact h471 hm v0 v1 v2 _s0 v3 v4

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-79] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h472 hm _s0 v0 v1

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-81] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h474 hm _s0 v0 v1

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-82] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h475 hm _s0 v0 v1

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-7] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h478 hm v0 v1 _s0

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h608 hm arg
  exact h480 hm v0 _s0

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-23] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h547 hm arg)
  exact h487 hm v0 _s0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,8,86,87] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 84 := fun arg => h668 hm arg
  exact h488 hm v0 v1 _s0 v2 v3

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-86] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h491 hm v0 _s0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-87] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h492 hm v0 _s0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,12,84,87] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 84 := fun arg => h668 hm arg
  exact h498 hm v0 v1 v2 _s0 v3

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,26,84,87] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 84 := fun arg => h668 hm arg
  exact h499 hm v0 v1 v2 _s0 v3

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,24,84,86] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 84 := fun arg => h668 hm arg
  exact h504 hm v0 v1 v2 _s0 v3

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-84] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h505 hm _s0 v0 v1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-86] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h507 hm _s0 v0 v1

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-9] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h510 hm v0 v1 _s0

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h608 hm arg
  exact h512 hm v0 _s0

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-25] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h547 hm arg)
  exact h516 hm v0 _s0 v1

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,10,90] := by
  intro v0 v1 v2
  have _s0 : ¬p 88 := fun arg => h679 hm arg
  exact h517 hm v0 v1 _s0 v2

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-90] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h520 hm v0 _s0 v1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,26,88] := by
  intro v0 v1 v2
  have _s0 : ¬p 88 := fun arg => h679 hm arg
  exact h526 hm v0 v1 v2 _s0

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-88] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h527 hm _s0 v0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-11] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h531 hm v0 v1 _s0

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h608 hm arg
  exact h533 hm v0 _s0

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,12] := by
  intro v0 v1
  have _s0 : ¬p 91 := fun arg => h686 hm arg
  exact h535 hm v0 v1 _s0

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h547 hm arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h543 hm v0 _s0 _s1

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h624 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h23 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h24 hm v0 arg
  have _s3 : p 39 := Classical.byContradiction (fun arg => h555 hm arg _s1)
  exact h56 hm _s3 _s2 _s0

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,41] := by
  intro v0 v1
  have _s0 : ¬p 41 := fun arg => h625 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h26 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h27 hm v0 arg
  have _s3 : p 42 := Classical.byContradiction (fun arg => h559 hm arg _s1)
  exact h76 hm _s3 _s2 v1 _s0

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,-91] := by
  intro v0 v1
  have _s0 : ¬p 70 := fun arg => h620 hm arg
  have _s1 : ¬p 69 := fun arg => h619 hm arg
  have _s2 : ¬p 31 := fun arg => h689 hm arg
  have _s3 : ¬p 45 := fun arg => h626 hm arg
  have _s4 : p 10 := Classical.byContradiction (fun arg => h529 hm v1 arg)
  have _s5 : ¬p 18 := fun arg => h311 hm _s0 _s4 arg
  have _s6 : ¬p 40 := fun arg => h60 hm arg _s5
  have _s7 : ¬p 32 := fun arg => h690 hm arg _s6
  have _s8 : p 11 := Classical.byContradiction (fun arg => h687 hm v1 arg)
  have _s9 : ¬p 52 := fun arg => h589 hm _s8 arg
  have _s10 : ¬p 24 := fun arg => h582 hm _s9 arg
  have _s11 : ¬p 89 := fun arg => h515 hm arg _s10
  have _s12 : ¬p 44 := fun arg => h84 hm arg _s5
  have _s13 : ¬p 35 := fun arg => h36 hm arg _s8
  have _s14 : p 8 := Classical.byContradiction (fun arg => h508 hm v0 arg)
  have _s15 : p 9 := Classical.byContradiction (fun arg => h681 hm v0 arg _s11)
  have _s16 : ¬p 20 := fun arg => h308 hm _s1 _s14 arg
  have _s17 : ¬p 34 := fun arg => h33 hm arg _s15
  have _s18 : ¬p 43 := fun arg => h81 hm arg _s16
  have _s19 : p 33 := Classical.byContradiction (fun arg => h552 hm _s2 _s7 arg _s17 _s13)
  have _s20 : p 6 := Classical.byContradiction (fun arg => h29 hm _s19 arg)
  have _s21 : ¬p 7 := fun arg => h30 hm _s19 arg
  have _s22 : p 46 := Classical.byContradiction (fun arg => h565 hm arg _s20)
  exact h107 hm _s22 _s21 _s18 _s12 _s3

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 70 := fun arg => h620 hm arg
  have _s1 : ¬p 31 := fun arg => h689 hm arg
  have _s2 : ¬p 61 := fun arg => h611 hm arg
  have _s3 : ¬p 45 := fun arg => h626 hm arg
  have _s4 : p 10 := Classical.byContradiction (fun arg => h529 hm v0 arg)
  have _s5 : p 11 := Classical.byContradiction (fun arg => h687 hm v0 arg)
  have _s6 : ¬p 18 := fun arg => h311 hm _s0 _s4 arg
  have _s7 : ¬p 35 := fun arg => h36 hm arg _s5
  have _s8 : ¬p 40 := fun arg => h60 hm arg _s6
  have _s9 : ¬p 44 := fun arg => h84 hm arg _s6
  have _s10 : ¬p 32 := fun arg => h690 hm arg _s8
  have _s11 : ¬p 87 := fun arg => h691 hm arg v0
  have _s12 : ¬p 8 := fun arg => h678 hm _s11 arg
  have _s13 : ¬p 34 := fun arg => h32 hm arg _s12
  have _s14 : p 33 := Classical.byContradiction (fun arg => h552 hm _s1 _s10 arg _s13 _s7)
  have _s15 : p 6 := Classical.byContradiction (fun arg => h29 hm _s14 arg)
  have _s16 : ¬p 7 := fun arg => h30 hm _s14 arg
  have _s17 : p 46 := Classical.byContradiction (fun arg => h565 hm arg _s15)
  have _s18 : ¬p 20 := fun arg => h228 hm _s2 _s15 arg
  have _s19 : p 43 := Classical.byContradiction (fun arg => h107 hm _s17 _s16 arg _s9 _s3)
  exact h81 hm _s19 _s18

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 90 := fun arg => h692 hm arg
  exact h685 hm _s0 v0

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h693 hm arg
  exact h6 hm v0 _s0

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h693 hm arg
  exact h35 hm v0 _s0

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h693 hm arg
  exact h172 hm v0 _s0

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h693 hm arg
  exact h383 hm v0 _s0

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h693 hm arg
  exact h440 hm v0 _s0

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h693 hm arg
  exact h482 hm v0 _s0

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 68 := fun arg => h618 hm arg
  have _s1 : ¬p 85 := fun arg => h699 hm arg
  have _s2 : p 6 := Classical.byContradiction (fun arg => h29 hm v0 arg)
  have _s3 : ¬p 7 := fun arg => h30 hm v0 arg
  have _s4 : ¬p 22 := fun arg => h305 hm _s0 _s2 arg
  have _s5 : p 83 := Classical.byContradiction (fun arg => h667 hm arg _s2)
  have _s6 : ¬p 86 := fun arg => h486 hm arg _s4
  exact h670 hm _s5 _s3 _s1 _s6

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 60 := fun arg => h610 hm arg
  have _s1 : ¬p 67 := fun arg => h617 hm arg
  have _s2 : ¬p 76 := fun arg => h697 hm arg
  have _s3 : ¬p 31 := fun arg => h689 hm arg
  have _s4 : p 4 := Classical.byContradiction (fun arg => h26 hm v0 arg)
  have _s5 : p 40 := Classical.byContradiction (fun arg => h690 hm v0 arg)
  have _s6 : p 42 := Classical.byContradiction (fun arg => h559 hm arg _s4)
  have _s7 : ¬p 22 := fun arg => h225 hm _s0 _s4 arg
  have _s8 : ¬p 24 := fun arg => h302 hm _s1 _s4 arg
  have _s9 : p 18 := Classical.byContradiction (fun arg => h60 hm _s5 arg)
  have _s10 : ¬p 19 := fun arg => h561 hm arg _s6
  have _s11 : ¬p 75 := fun arg => h381 hm arg _s7
  have _s12 : ¬p 74 := fun arg => h378 hm arg _s8
  have _s13 : p 77 := Classical.byContradiction (fun arg => h635 hm arg _s9)
  have _s14 : ¬p 3 := fun arg => h640 hm arg _s13
  have _s15 : p 72 := Classical.byContradiction (fun arg => h647 hm _s13 _s10 arg _s12 _s11 _s2)
  have _s16 : ¬p 2 := fun arg => h25 hm _s3 arg _s14
  exact h371 hm _s15 _s16

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h701 hm arg
  have _s1 : ¬p 35 := fun arg => h695 hm arg
  have _s2 : ¬p 33 := fun arg => h700 hm arg
  have _s3 : ¬p 31 := fun arg => h689 hm arg
  exact h552 hm _s3 _s0 _s2 v0 _s1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 34 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h32 hm _s0 v0

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 34 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h33 hm _s0 v0

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h573 hm v0 _s0

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h703 hm arg)
  have _s1 : ¬p 62 := fun arg => h612 hm arg
  exact h231 hm _s1 _s0 v0

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h703 hm arg)
  have _s1 : ¬p 69 := fun arg => h619 hm arg
  exact h308 hm _s1 _s0 v0

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h678 hm v0 _s0

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 51 := Classical.byContradiction (fun arg => h705 hm arg)
  exact h577 hm v0 _s0

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h706 hm arg
  exact h12 hm v0 _s0

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h706 hm arg
  exact h60 hm v0 _s0

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h706 hm arg
  exact h84 hm v0 _s0

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h706 hm arg
  exact h119 hm v0 _s0

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h706 hm arg
  exact h167 hm v0 _s0

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h706 hm arg
  exact h387 hm v0 _s0

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h707 hm arg
  exact h13 hm v0 _s0

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h707 hm arg
  exact h81 hm v0 _s0

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h707 hm arg
  exact h116 hm v0 _s0

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h707 hm arg
  exact h164 hm v0 _s0

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h707 hm arg
  exact h444 hm v0 _s0

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90] := by
  intro v0
  have _s0 : p 87 := Classical.byContradiction (fun arg => h708 hm arg)
  have _s1 : ¬p 9 := fun arg => h704 hm arg
  exact h681 hm _s0 _s1 v0

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 87 := Classical.byContradiction (fun arg => h708 hm arg)
  exact h684 hm v0 _s0

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h718 hm arg
  have _s1 : ¬p 9 := fun arg => h704 hm arg
  have _s2 : p 51 := Classical.byContradiction (fun arg => h705 hm arg)
  have _s3 : ¬p 49 := fun arg => h713 hm arg
  have _s4 : ¬p 50 := fun arg => h627 hm arg
  exact h151 hm _s2 _s1 v0 _s0 _s3 _s4

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 89 := Classical.byContradiction (fun arg => h721 hm arg)
  exact h515 hm _s0 v0

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h113 hm _s0 v0

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h724 hm arg)
  exact h582 hm v0 _s0

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-3] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h724 hm arg)
  have _s1 : ¬p 59 := fun arg => h609 hm arg
  exact h222 hm _s1 v0 _s0

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h724 hm arg)
  have _s1 : ¬p 67 := fun arg => h617 hm arg
  exact h302 hm _s1 v0 _s0

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h724 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h439 hm v0 _s1 _s0

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : p 22 := Classical.byContradiction (fun arg => h725 hm arg)
  have _s1 : ¬p 68 := fun arg => h618 hm arg
  exact h305 hm _s1 v0 _s0

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87] := by
  intro v0
  have _s0 : p 22 := Classical.byContradiction (fun arg => h725 hm arg)
  exact h669 hm v0 _s0

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76] := by
  intro v0
  have _s0 : p 22 := Classical.byContradiction (fun arg => h725 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h382 hm v0 _s1 _s0

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h726 hm arg)
  have _s1 : ¬p 55 := fun arg => h714 hm arg
  have _s2 : ¬p 25 := fun arg => h722 hm arg
  have _s3 : ¬p 54 := fun arg => h719 hm arg
  have _s4 : ¬p 56 := fun arg => h628 hm arg
  have _s5 : ¬p 57 := fun arg => h696 hm arg
  exact h176 hm _s0 _s2 v0 _s3 _s1 _s4 _s5

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : ¬p 2 := fun arg => h727 hm arg
  exact h2 hm v0 _s0

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 2 := fun arg => h727 hm arg
  exact h50 hm v0 _s0

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 2 := fun arg => h727 hm arg
  exact h371 hm v0 _s0

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 53 := Classical.byContradiction (fun arg => h733 hm arg)
  have _s1 : ¬p 2 := fun arg => h727 hm arg
  exact h160 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h737 hm)

theorem decoded : (numeric data).relabel (decode 6 7) = specification 6 7 [] := by rfl

theorem covered : (specification 6 7 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 7) unsat

#print axioms covered

end Green28R06.Pair06x07

