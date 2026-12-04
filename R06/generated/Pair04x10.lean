import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x10

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [2],
   [10],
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
   [12],
   [32],
   [-33,1],
   [-33,-2],
   [33,-1,2],
   [-34,3]]

private def chunk1 : List (List Int) :=
  [[-34,-4],
   [34,-3,4],
   [-35,5],
   [-35,-6],
   [35,-5,6],
   [-36,7],
   [-36,-8],
   [36,-7,8],
   [-37,9],
   [-37,-10],
   [37,-9,10],
   [33,34,35,36,37],
   [-38,1],
   [-38,11],
   [38,-1,-11],
   [-38,2],
   [-38,12],
   [-39,1],
   [-39,13],
   [39,-1,-13],
   [-40,3],
   [-40,11],
   [40,-3,-11],
   [-39,2,40]]

private def chunk2 : List (List Int) :=
  [[-39,14,40],
   [-2,-14,-40],
   [-40,4,39],
   [-40,12,39],
   [-4,-12,-39],
   [-41,1],
   [-41,15],
   [41,-1,-15],
   [-42,3],
   [-42,13],
   [42,-3,-13],
   [-43,5],
   [-43,11],
   [43,-5,-11],
   [-41,2,42,43],
   [-41,16,42,43],
   [-2,-16,-42],
   [-2,-16,-43],
   [-42,4,41,43],
   [-42,14,41,43],
   [-4,-14,-41],
   [-4,-14,-43],
   [-43,6,41,42],
   [-43,12,41,42]]

private def chunk3 : List (List Int) :=
  [[-6,-12,-41],
   [-6,-12,-42],
   [-44,1],
   [-44,17],
   [44,-1,-17],
   [-45,3],
   [-45,15],
   [45,-3,-15],
   [-46,5],
   [-46,13],
   [46,-5,-13],
   [-47,7],
   [-47,11],
   [47,-7,-11],
   [-44,2,45,46,47],
   [-44,18,45,46,47],
   [-2,-18,-45],
   [-2,-18,-46],
   [-2,-18,-47],
   [-45,4,44,46,47],
   [-45,16,44,46,47],
   [-4,-16,-44],
   [-4,-16,-46],
   [-4,-16,-47]]

private def chunk4 : List (List Int) :=
  [[-46,6,44,45,47],
   [-46,14,44,45,47],
   [-6,-14,-44],
   [-6,-14,-45],
   [-6,-14,-47],
   [-47,8,44,45,46],
   [-47,12,44,45,46],
   [-8,-12,-44],
   [-8,-12,-45],
   [-8,-12,-46],
   [-48,1],
   [-48,19],
   [48,-1,-19],
   [-49,3],
   [-49,17],
   [49,-3,-17],
   [-50,5],
   [-50,15],
   [50,-5,-15],
   [-51,7],
   [-51,13],
   [51,-7,-13],
   [-52,9],
   [-52,11]]

private def chunk5 : List (List Int) :=
  [[52,-9,-11],
   [-48,2,49,50,51,52],
   [-48,20,49,50,51,52],
   [-2,-20,-49],
   [-2,-20,-50],
   [-2,-20,-51],
   [-2,-20,-52],
   [-49,4,48,50,51,52],
   [-49,18,48,50,51,52],
   [-4,-18,-48],
   [-4,-18,-50],
   [-4,-18,-51],
   [-4,-18,-52],
   [-50,6,48,49,51,52],
   [-50,16,48,49,51,52],
   [-6,-16,-48],
   [-6,-16,-49],
   [-6,-16,-51],
   [-6,-16,-52],
   [-51,8,48,49,50,52],
   [-51,14,48,49,50,52],
   [-8,-14,-48],
   [-8,-14,-49],
   [-8,-14,-50]]

private def chunk6 : List (List Int) :=
  [[-8,-14,-52],
   [-52,10,48,49,50,51],
   [-52,12,48,49,50,51],
   [-10,-12,-48],
   [-10,-12,-49],
   [-10,-12,-50],
   [-10,-12,-51],
   [-53,1],
   [-53,21],
   [53,-1,-21],
   [-54,3],
   [-54,19],
   [54,-3,-19],
   [-55,5],
   [-55,17],
   [55,-5,-17],
   [-56,7],
   [-56,15],
   [56,-7,-15],
   [-57,9],
   [-57,13],
   [57,-9,-13],
   [-53,2,54,55,56,57],
   [-53,22,54,55,56,57]]

private def chunk7 : List (List Int) :=
  [[-2,-22,-54],
   [-2,-22,-55],
   [-2,-22,-56],
   [-2,-22,-57],
   [-54,4,53,55,56,57],
   [-54,20,53,55,56,57],
   [-4,-20,-53],
   [-4,-20,-55],
   [-4,-20,-56],
   [-4,-20,-57],
   [-55,6,53,54,56,57],
   [-55,18,53,54,56,57],
   [-6,-18,-53],
   [-6,-18,-54],
   [-6,-18,-56],
   [-6,-18,-57],
   [-56,8,53,54,55,57],
   [-56,16,53,54,55,57],
   [-8,-16,-53],
   [-8,-16,-54],
   [-8,-16,-55],
   [-8,-16,-57],
   [-57,10,53,54,55,56],
   [-57,14,53,54,55,56]]

private def chunk8 : List (List Int) :=
  [[-10,-14,-53],
   [-10,-14,-54],
   [-10,-14,-55],
   [-10,-14,-56],
   [-58,1],
   [-58,23],
   [58,-1,-23],
   [-59,3],
   [-59,21],
   [59,-3,-21],
   [-60,5],
   [-60,19],
   [60,-5,-19],
   [-61,7],
   [-61,17],
   [61,-7,-17],
   [-62,9],
   [-62,15],
   [62,-9,-15],
   [-58,2,59,60,61,62],
   [-58,24,59,60,61,62],
   [-2,-24,-59],
   [-2,-24,-60],
   [-2,-24,-61]]

private def chunk9 : List (List Int) :=
  [[-2,-24,-62],
   [-59,4,58,60,61,62],
   [-59,22,58,60,61,62],
   [-4,-22,-58],
   [-4,-22,-60],
   [-4,-22,-61],
   [-4,-22,-62],
   [-60,6,58,59,61,62],
   [-60,20,58,59,61,62],
   [-6,-20,-58],
   [-6,-20,-59],
   [-6,-20,-61],
   [-6,-20,-62],
   [-61,8,58,59,60,62],
   [-61,18,58,59,60,62],
   [-8,-18,-58],
   [-8,-18,-59],
   [-8,-18,-60],
   [-8,-18,-62],
   [-62,10,58,59,60,61],
   [-62,16,58,59,60,61],
   [-10,-16,-58],
   [-10,-16,-59],
   [-10,-16,-60]]

private def chunk10 : List (List Int) :=
  [[-10,-16,-61],
   [-63,1],
   [-63,25],
   [63,-1,-25],
   [-64,3],
   [-64,23],
   [64,-3,-23],
   [-65,5],
   [-65,21],
   [65,-5,-21],
   [-66,7],
   [-66,19],
   [66,-7,-19],
   [-67,9],
   [-67,17],
   [67,-9,-17],
   [-63,2,64,65,66,67],
   [-63,26,64,65,66,67],
   [-2,-26,-64],
   [-2,-26,-65],
   [-2,-26,-66],
   [-2,-26,-67],
   [-64,4,63,65,66,67],
   [-64,24,63,65,66,67]]

private def chunk11 : List (List Int) :=
  [[-4,-24,-63],
   [-4,-24,-65],
   [-4,-24,-66],
   [-4,-24,-67],
   [-65,6,63,64,66,67],
   [-65,22,63,64,66,67],
   [-6,-22,-63],
   [-6,-22,-64],
   [-6,-22,-66],
   [-6,-22,-67],
   [-66,8,63,64,65,67],
   [-66,20,63,64,65,67],
   [-8,-20,-63],
   [-8,-20,-64],
   [-8,-20,-65],
   [-8,-20,-67],
   [-67,10,63,64,65,66],
   [-67,18,63,64,65,66],
   [-10,-18,-63],
   [-10,-18,-64],
   [-10,-18,-65],
   [-10,-18,-66],
   [-68,1],
   [-68,27]]

private def chunk12 : List (List Int) :=
  [[68,-1,-27],
   [-69,3],
   [-69,25],
   [69,-3,-25],
   [-70,5],
   [-70,23],
   [70,-5,-23],
   [-71,7],
   [-71,21],
   [71,-7,-21],
   [-72,9],
   [-72,19],
   [72,-9,-19],
   [-68,2,69,70,71,72],
   [-68,28,69,70,71,72],
   [-2,-28,-69],
   [-2,-28,-70],
   [-2,-28,-71],
   [-2,-28,-72],
   [-69,4,68,70,71,72],
   [-69,26,68,70,71,72],
   [-4,-26,-68],
   [-4,-26,-70],
   [-4,-26,-71]]

private def chunk13 : List (List Int) :=
  [[-4,-26,-72],
   [-70,6,68,69,71,72],
   [-70,24,68,69,71,72],
   [-6,-24,-68],
   [-6,-24,-69],
   [-6,-24,-71],
   [-6,-24,-72],
   [-71,8,68,69,70,72],
   [-71,22,68,69,70,72],
   [-8,-22,-68],
   [-8,-22,-69],
   [-8,-22,-70],
   [-8,-22,-72],
   [-72,10,68,69,70,71],
   [-72,20,68,69,70,71],
   [-10,-20,-68],
   [-10,-20,-69],
   [-10,-20,-70],
   [-10,-20,-71],
   [-73,1],
   [-73,29],
   [73,-1,-29],
   [-74,3],
   [-74,27]]

private def chunk14 : List (List Int) :=
  [[74,-3,-27],
   [-75,5],
   [-75,25],
   [75,-5,-25],
   [-76,7],
   [-76,23],
   [76,-7,-23],
   [-77,9],
   [-77,21],
   [77,-9,-21],
   [-73,2,74,75,76,77],
   [-73,30,74,75,76,77],
   [-2,-30,-74],
   [-2,-30,-75],
   [-2,-30,-76],
   [-2,-30,-77],
   [-74,4,73,75,76,77],
   [-74,28,73,75,76,77],
   [-4,-28,-73],
   [-4,-28,-75],
   [-4,-28,-76],
   [-4,-28,-77],
   [-75,6,73,74,76,77],
   [-75,26,73,74,76,77]]

private def chunk15 : List (List Int) :=
  [[-6,-26,-73],
   [-6,-26,-74],
   [-6,-26,-76],
   [-6,-26,-77],
   [-76,8,73,74,75,77],
   [-76,24,73,74,75,77],
   [-8,-24,-73],
   [-8,-24,-74],
   [-8,-24,-75],
   [-8,-24,-77],
   [-77,10,73,74,75,76],
   [-77,22,73,74,75,76],
   [-10,-22,-73],
   [-10,-22,-74],
   [-10,-22,-75],
   [-10,-22,-76],
   [-78,1],
   [-78,31],
   [78,-1,-31],
   [-79,3],
   [-79,29],
   [79,-3,-29],
   [-80,5],
   [-80,27]]

private def chunk16 : List (List Int) :=
  [[80,-5,-27],
   [-81,7],
   [-81,25],
   [81,-7,-25],
   [-82,9],
   [-82,23],
   [82,-9,-23],
   [-78,2,79,80,81,82],
   [-78,32,79,80,81,82],
   [-2,-32,-79],
   [-2,-32,-80],
   [-2,-32,-81],
   [-2,-32,-82],
   [-79,4,78,80,81,82],
   [-79,30,78,80,81,82],
   [-4,-30,-78],
   [-4,-30,-80],
   [-4,-30,-81],
   [-4,-30,-82],
   [-80,6,78,79,81,82],
   [-80,28,78,79,81,82],
   [-6,-28,-78],
   [-6,-28,-79],
   [-6,-28,-81]]

private def chunk17 : List (List Int) :=
  [[-6,-28,-82],
   [-81,8,78,79,80,82],
   [-81,26,78,79,80,82],
   [-8,-26,-78],
   [-8,-26,-79],
   [-8,-26,-80],
   [-8,-26,-82],
   [-82,10,78,79,80,81],
   [-82,24,78,79,80,81],
   [-10,-24,-78],
   [-10,-24,-79],
   [-10,-24,-80],
   [-10,-24,-81],
   [-83,3],
   [-83,31],
   [83,-3,-31],
   [-84,5],
   [-84,29],
   [84,-5,-29],
   [-85,7],
   [-85,27],
   [85,-7,-27],
   [-86,9],
   [-86,25]]

private def chunk18 : List (List Int) :=
  [[86,-9,-25],
   [-83,4,84,85,86],
   [-83,32,84,85,86],
   [-4,-32,-84],
   [-4,-32,-85],
   [-4,-32,-86],
   [-84,6,83,85,86],
   [-84,30,83,85,86],
   [-6,-30,-83],
   [-6,-30,-85],
   [-6,-30,-86],
   [-85,8,83,84,86],
   [-85,28,83,84,86],
   [-8,-28,-83],
   [-8,-28,-84],
   [-8,-28,-86],
   [-86,10,83,84,85],
   [-86,26,83,84,85],
   [-10,-26,-83],
   [-10,-26,-84],
   [-10,-26,-85],
   [-87,5],
   [-87,31],
   [87,-5,-31]]

private def chunk19 : List (List Int) :=
  [[-88,7],
   [-88,29],
   [88,-7,-29],
   [-89,9],
   [-89,27],
   [89,-9,-27],
   [-87,6,88,89],
   [-87,32,88,89],
   [-6,-32,-88],
   [-6,-32,-89],
   [-88,8,87,89],
   [-88,30,87,89],
   [-8,-30,-87],
   [-8,-30,-89],
   [-89,10,87,88],
   [-89,28,87,88],
   [-10,-28,-87],
   [-10,-28,-88],
   [-90,7],
   [-90,31],
   [90,-7,-31],
   [-91,9],
   [-91,29],
   [91,-9,-29]]

private def chunk20 : List (List Int) :=
  [[-90,8,91],
   [-90,32,91],
   [-8,-32,-91],
   [-91,10,90],
   [-91,30,90],
   [-10,-30,-90],
   [-92,9],
   [-92,31],
   [92,-9,-31],
   [-92,10],
   [-92,32]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-2] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,3] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-4] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,5] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-6] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,7] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-8] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-10] := hm 1 9 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,34,35,36,37] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-11] := hm 1 14 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,13] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-13] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3,-11] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-40] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,4,39] := hm 2 2 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-39] := hm 2 4 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,15] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-15] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,3] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,13] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3,-13] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,5] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5,-11] := hm 2 13 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-42] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-43] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,14,41,43] := hm 2 19 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,6,41,42] := hm 2 22 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-41] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-42] := hm 3 1 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,17] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-17] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,3] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,15] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3,-15] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,5] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,13] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5,-13] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,7] := hm 3 11 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-7,-11] := hm 3 13 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-45] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-46] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-47] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,4,44,46,47] := hm 3 19 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,14,44,45,47] := hm 4 1 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,8,44,45,46] := hm 4 5 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-44] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-45] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-46] := hm 4 9 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-19] := hm 4 12 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-17] := hm 4 15 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5,-15] := hm 4 18 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-7,-13] := hm 4 21 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-9,-11] := hm 5 0 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-49] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-50] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-51] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-52] := hm 5 6 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-52] := hm 5 12 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-52] := hm 5 18 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-52] := hm 6 0 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-48] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-49] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-50] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-51] := hm 6 6 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-21] := hm 6 9 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,19] := hm 6 11 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 6 13 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,15] := hm 6 17 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,13] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-9,-13] := hm 6 21 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,22,54,55,56,57] := hm 6 23 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-55] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-56] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-57] := hm 7 3 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,54,56,57] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,18,53,54,56,57] := hm 7 11 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,8,53,54,55,57] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,16,53,54,55,57] := hm 7 17 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,14,53,54,55,56] := hm 7 23 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-53] := hm 8 0 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-55] := hm 8 2 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-56] := hm 8 3 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,23] := hm 8 5 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-23] := hm 8 6 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,3] := hm 8 7 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,19] := hm 8 11 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,17] := hm 8 14 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-7,-17] := hm 8 15 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,15] := hm 8 17 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-9,-15] := hm 8 18 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,24,59,60,61,62] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-59] := hm 8 21 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-61] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-62] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,4,58,60,61,62] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,22,58,60,61,62] := hm 9 2 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,8,58,59,60,62] := hm 9 13 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,58,59,60,62] := hm 9 14 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,16,58,59,60,61] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-58] := hm 9 21 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-59] := hm 9 22 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-61] := hm 10 0 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,25] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-25] := hm 10 3 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,23] := hm 10 5 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,5] := hm 10 7 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,19] := hm 10 11 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,17] := hm 10 14 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-9,-17] := hm 10 15 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,26,64,65,66,67] := hm 10 17 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-64] := hm 10 18 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-65] := hm 10 19 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-67] := hm 10 21 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,65,66,67] := hm 10 22 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,24,63,65,66,67] := hm 10 23 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,64,66,67] := hm 11 4 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,22,63,64,66,67] := hm 11 5 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,18,63,64,65,66] := hm 11 17 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-63] := hm 11 18 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-64] := hm 11 19 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-65] := hm 11 20 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-1,-27] := hm 12 0 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,25] := hm 12 2 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,23] := hm 12 5 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,19] := hm 12 11 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,28,69,70,71,72] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 12 15 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-70] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 12 17 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,4,68,70,71,72] := hm 12 19 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,26,68,70,71,72] := hm 12 20 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,6,68,69,71,72] := hm 13 1 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,24,68,69,71,72] := hm 13 2 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,69,70,72] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,68,69,70,72] := hm 13 8 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,29] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-1,-29] := hm 13 21 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,25] := hm 14 2 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,23] := hm 14 5 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-9,-21] := hm 14 9 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 14 12 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-75] := hm 14 13 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 14 14 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-77] := hm 14 15 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-73] := hm 15 12 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-74] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-75] := hm 15 14 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-76] := hm 15 15 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-1,-31] := hm 15 18 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-3,-29] := hm 15 21 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-5,-27] := hm 16 0 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-7,-25] := hm 16 3 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-9,-23] := hm 16 6 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-79] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 16 12 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-78] := hm 16 15 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-78] := hm 16 21 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-78] := hm 17 3 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-3,-31] := hm 17 15 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,29] := hm 17 17 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,25] := hm 17 23 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-9,-25] := hm 18 0 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-84] := hm 18 3 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-85] := hm 18 4 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-86] := hm 18 5 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-83] := hm 18 13 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-83] := hm 18 18 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-84] := hm 18 19 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-85] := hm 18 20 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,5] := hm 18 21 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-5,-31] := hm 18 23 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,29] := hm 19 1 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,27] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-9,-27] := hm 19 5 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,6,88,89] := hm 19 6 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-88] := hm 19 8 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-89] := hm 19 9 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-87] := hm 19 16 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-88] := hm 19 17 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-7,-31] := hm 19 20 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,29] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-9,-29] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,8,91] := hm 20 0 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-91] := hm 20 2 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-90] := hm 20 5 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-9,-31] := hm 20 8 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h8 hm _s0 v0

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h18 hm _s0 v0

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h22 hm v0 _s0

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h34 hm v0 _s0

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,35,36] := by
  intro v0 v1 v2
  have _s0 : ¬p 32 := fun arg => h496 hm arg
  have _s1 : ¬p 36 := fun arg => h497 hm arg
  exact h36 hm _s0 v0 v1 v2 _s1

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h494 hm arg)
  exact h39 hm v0 _s0 _s1

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h44 hm v0 _s0 v1

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h494 hm arg)
  exact h47 hm v0 v1 _s0

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h50 hm _s0 v0 v1

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-39] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h494 hm arg)
  exact h62 hm v0 v1 _s0

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h65 hm _s0 v0 v1

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h66 hm _s0 v0 v1

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-41] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h73 hm v0 _s0 v1

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h74 hm v0 _s0 v1

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h494 hm arg)
  exact h86 hm v0 v1 _s0

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h89 hm _s0 v0 v1

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h90 hm _s0 v0 v1

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h91 hm _s0 v0 v1

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h104 hm v0 _s0 v1

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-45] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h105 hm v0 _s0 v1

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-46] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h106 hm v0 _s0 v1

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h494 hm arg)
  exact h121 hm v0 _s0 _s1

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h124 hm _s0 v0 v1

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h125 hm _s0 v0 v1

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 51 := Classical.byContradiction (fun arg => h519 hm arg)
  exact h127 hm _s0 v0 _s1

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 51 := Classical.byContradiction (fun arg => h519 hm arg)
  exact h133 hm v0 v1 _s0

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 51 := Classical.byContradiction (fun arg => h519 hm arg)
  exact h139 hm v0 v1 _s0

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 51 := Classical.byContradiction (fun arg => h519 hm arg)
  exact h145 hm v0 v1 _s0

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h148 hm _s0 _s1 v0

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 47 := fun arg => h527 hm arg
  exact h518 hm _s0 v0

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h149 hm _s0 _s1 v0

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h150 hm _s0 _s1 v0

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h151 hm _s0 _s1 v0

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h528 hm arg
  exact h156 hm v0 _s0

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h166 hm v0 _s0 v1

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,22,55,56,57] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h533 hm arg
  exact h168 hm v0 v1 _s0 v2 v3 v4

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h170 hm _s0 v0 v1

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h171 hm _s0 v0 v1

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h172 hm _s0 v0 v1

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,56,57] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h533 hm arg
  exact h179 hm v0 v1 v2 _s0 v3 v4

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,18,53,56,57] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h533 hm arg
  exact h180 hm v0 v1 v2 _s0 v3 v4

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,8,53,55,57] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h533 hm arg
  exact h185 hm v0 v1 v2 _s0 v3 v4

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,16,53,55,57] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h533 hm arg
  exact h186 hm v0 v1 v2 _s0 v3 v4

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,14,53,55,56] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h533 hm arg
  exact h192 hm v0 v1 v2 _s0 v3 v4

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-53] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h193 hm _s0 v0 v1

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-55] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h195 hm _s0 v0 v1

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-56] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h196 hm _s0 v0 v1

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h199 hm v0 _s0 v1

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h528 hm arg
  exact h204 hm v0 _s0

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h211 hm v0 _s0 v1

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,24,59,61,62] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h548 hm arg
  exact h213 hm v0 v1 v2 _s0 v3 v4

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h214 hm _s0 v0 v1

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h216 hm _s0 v0 v1

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h217 hm _s0 v0 v1

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,4,58,61,62] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h548 hm arg
  exact h218 hm v0 v1 v2 _s0 v3 v4

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,22,58,61,62] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h548 hm arg
  exact h219 hm v0 v1 v2 _s0 v3 v4

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,8,58,59,62] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h548 hm arg
  exact h230 hm v0 v1 v2 v3 _s0 v4

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,58,59,62] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h548 hm arg
  exact h231 hm v0 v1 v2 v3 _s0 v4

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,16,58,59,61] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h548 hm arg
  exact h237 hm v0 v1 v2 v3 _s0 v4

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-58] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h238 hm _s0 v0 v1

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-59] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h239 hm _s0 v0 v1

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-61] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h244 hm v0 _s0 v1

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h528 hm arg
  exact h252 hm v0 _s0

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h256 hm v0 _s0 v1

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,26,64,65,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h563 hm arg
  exact h258 hm v0 v1 v2 v3 _s0 v4

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h259 hm _s0 v0 v1

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h260 hm _s0 v0 v1

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h262 hm _s0 v0 v1

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,65,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h563 hm arg
  exact h263 hm v0 v1 v2 v3 _s0 v4

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,24,63,65,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h563 hm arg
  exact h264 hm v0 v1 v2 v3 _s0 v4

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,64,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h563 hm arg
  exact h269 hm v0 v1 v2 v3 _s0 v4

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,22,63,64,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h563 hm arg
  exact h270 hm v0 v1 v2 v3 _s0 v4

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,18,63,64,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h563 hm arg
  exact h282 hm v0 v1 v2 v3 v4 _s0

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-63] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h283 hm _s0 v0 v1

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-64] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h284 hm _s0 v0 v1

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-65] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h285 hm _s0 v0 v1

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h289 hm v0 _s0 v1

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h528 hm arg
  exact h300 hm v0 _s0

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,28,69,70,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h578 hm arg
  exact h303 hm v0 v1 v2 v3 v4 _s0

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h304 hm _s0 v0 v1

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h305 hm _s0 v0 v1

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h306 hm _s0 v0 v1

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,4,68,70,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h578 hm arg
  exact h308 hm v0 v1 v2 v3 v4 _s0

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,26,68,70,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h578 hm arg
  exact h309 hm v0 v1 v2 v3 v4 _s0

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,6,68,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h578 hm arg
  exact h314 hm v0 v1 v2 v3 v4 _s0

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,24,68,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h578 hm arg
  exact h315 hm v0 v1 v2 v3 v4 _s0

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,69,70] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h578 hm arg
  exact h320 hm v0 v1 v2 v3 v4 _s0

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,68,69,70] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h578 hm arg
  exact h321 hm v0 v1 v2 v3 v4 _s0

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  exact h334 hm v0 _s0 v1

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h346 hm v0 _s0 v1

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h349 hm _s0 v0 v1

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h350 hm _s0 v0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h351 hm _s0 v0 v1

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h352 hm _s0 v0 v1

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-73] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h373 hm _s0 v0 v1

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-74] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h374 hm _s0 v0 v1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-75] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h375 hm _s0 v0 v1

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-76] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h376 hm _s0 v0 v1

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h492 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h495 hm arg)
  exact h379 hm v0 _s0 _s1

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h391 hm v0 _s0 v1

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h394 hm _s0 _s1 v0

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h395 hm _s0 _s1 v0

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h396 hm _s0 _s1 v0

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h397 hm _s0 _s1 v0

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 81 := fun arg => h604 hm arg
  exact h600 hm _s0 v0

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h605 hm arg
  exact h14 hm v0 _s0

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h605 hm arg
  exact h198 hm v0 _s0

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h605 hm arg
  exact h246 hm v0 _s0

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h605 hm arg
  exact h294 hm v0 _s0

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h605 hm arg
  exact h342 hm v0 _s0

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h599 hm arg)
  exact h400 hm v0 v1 _s0

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h599 hm arg)
  exact h406 hm v0 v1 _s0

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h599 hm arg)
  exact h412 hm v0 v1 _s0

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-3] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h495 hm arg)
  exact h424 hm v0 v1 _s0

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h433 hm v0 _s0 v1

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-84] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h436 hm v0 _s0 v1

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-85] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h437 hm v0 _s0 v1

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-86] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h438 hm v0 _s0 v1

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-83] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h451 hm _s0 v0 v1

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-84] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h452 hm _s0 v0 v1

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-85] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h453 hm _s0 v0 v1

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-5] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h495 hm arg)
  exact h456 hm v0 v1 _s0

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h462 hm v0 _s0 v1

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-88] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h465 hm v0 _s0 v1

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-89] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h466 hm v0 _s0 v1

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-87] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h473 hm _s0 v0 v1

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-88] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h474 hm _s0 v0 v1

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-7] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h495 hm arg)
  exact h477 hm v0 v1 _s0

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-29] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h480 hm v0 _s0 v1

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-91] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h483 hm v0 _s0 v1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-90] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h486 hm _s0 v0 v1

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h493 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h495 hm arg)
  exact h489 hm v0 _s0 _s1

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-91] := by
  intro v0 v1
  have _s0 : ¬p 78 := fun arg => h601 hm arg
  have _s1 : ¬p 50 := fun arg => h531 hm arg
  have _s2 : ¬p 80 := fun arg => h603 hm arg
  have _s3 : ¬p 63 := fun arg => h608 hm arg
  have _s4 : ¬p 57 := fun arg => h607 hm arg
  have _s5 : ¬p 49 := fun arg => h530 hm arg
  have _s6 : p 28 := Classical.byContradiction (fun arg => h479 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h382 hm _s0 arg _s6
  have _s8 : ¬p 58 := fun arg => h200 hm arg _s7
  have _s9 : ¬p 44 := fun arg => h78 hm arg _s7
  have _s10 : ¬p 7 := fun arg => h630 hm arg v1
  have _s11 : p 46 := Classical.byContradiction (fun arg => h511 hm arg v0)
  have _s12 : ¬p 12 := fun arg => h118 hm _s1 v0 arg
  have _s13 : ¬p 24 := fun arg => h388 hm _s2 v0 arg
  have _s14 : ¬p 17 := fun arg => h514 hm arg _s11
  have _s15 : ¬p 45 := fun arg => h82 hm arg _s12
  have _s16 : ¬p 62 := fun arg => h243 hm arg _s13
  have _s17 : p 43 := Classical.byContradiction (fun arg => h102 hm _s11 _s10 arg _s9 _s15)
  have _s18 : p 16 := Classical.byContradiction (fun arg => h76 hm _s17 arg)
  have _s19 : p 66 := Classical.byContradiction (fun arg => h564 hm arg _s18)
  have _s20 : p 60 := Classical.byContradiction (fun arg => h208 hm arg v0 _s18)
  have _s21 : p 64 := Classical.byContradiction (fun arg => h573 hm _s19 _s14 _s16 _s3 arg)
  have _s22 : p 61 := Classical.byContradiction (fun arg => h556 hm _s20 _s10 _s4 _s8 arg)
  have _s23 : p 4 := Classical.byContradiction (fun arg => h248 hm _s21 arg)
  have _s24 : p 14 := Classical.byContradiction (fun arg => h210 hm _s22 arg)
  exact h115 hm _s5 _s23 _s24

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 78 := fun arg => h601 hm arg
  have _s1 : ¬p 49 := fun arg => h530 hm arg
  have _s2 : p 28 := Classical.byContradiction (fun arg => h479 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h382 hm _s0 arg _s2
  have _s4 : ¬p 33 := fun arg => h24 hm arg _s3
  have _s5 : ¬p 41 := fun arg => h57 hm arg _s3
  have _s6 : ¬p 6 := fun arg => h633 hm arg v0
  have _s7 : ¬p 35 := fun arg => h30 hm arg _s6
  have _s8 : p 34 := Classical.byContradiction (fun arg => h498 hm _s4 arg _s7)
  have _s9 : p 4 := Classical.byContradiction (fun arg => h27 hm _s8 arg)
  have _s10 : ¬p 5 := fun arg => h28 hm _s8 arg
  have _s11 : p 42 := Classical.byContradiction (fun arg => h505 hm arg _s9)
  have _s12 : ¬p 14 := fun arg => h115 hm _s1 _s9 arg
  have _s13 : p 40 := Classical.byContradiction (fun arg => h71 hm _s11 _s10 arg _s5)
  exact h55 hm _s13 _s12

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 90 := fun arg => h634 hm arg
  exact h629 hm _s0 v0

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h635 hm arg
  exact h17 hm v0 _s0

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h635 hm arg
  exact h333 hm v0 _s0

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h635 hm arg
  exact h426 hm v0 _s0

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h635 hm arg
  exact h458 hm v0 _s0

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3,36] := by
  intro v0 v1
  have _s0 : ¬p 49 := fun arg => h530 hm arg
  have _s1 : ¬p 33 := fun arg => h24 hm arg v0
  have _s2 : ¬p 41 := fun arg => h57 hm arg v0
  have _s3 : p 34 := Classical.byContradiction (fun arg => h498 hm _s1 arg v1)
  have _s4 : p 4 := Classical.byContradiction (fun arg => h27 hm _s3 arg)
  have _s5 : ¬p 5 := fun arg => h28 hm _s3 arg
  have _s6 : p 42 := Classical.byContradiction (fun arg => h505 hm arg _s4)
  have _s7 : ¬p 14 := fun arg => h115 hm _s0 _s4 arg
  have _s8 : p 40 := Classical.byContradiction (fun arg => h71 hm _s6 _s5 arg _s2)
  exact h55 hm _s8 _s7

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5,46,36] := by
  intro v0 v1 v2
  have _s0 : ¬p 79 := fun arg => h602 hm arg
  have _s1 : ¬p 87 := fun arg => h639 hm arg
  have _s2 : p 2 := Classical.byContradiction (fun arg => h640 hm arg v2)
  have _s3 : p 39 := Classical.byContradiction (fun arg => h501 hm arg _s2)
  have _s4 : ¬p 26 := fun arg => h385 hm _s0 v0 arg
  have _s5 : p 86 := Classical.byContradiction (fun arg => h622 hm arg v0)
  have _s6 : ¬p 12 := fun arg => h83 hm v1 v0 arg
  have _s7 : ¬p 88 := fun arg => h461 hm arg _s4
  have _s8 : ¬p 38 := fun arg => h43 hm arg _s6
  have _s9 : p 5 := Classical.byContradiction (fun arg => h463 hm _s5 arg _s1 _s7)
  have _s10 : p 3 := Classical.byContradiction (fun arg => h51 hm _s3 arg _s8)
  have _s11 : ¬p 34 := fun arg => h28 hm arg _s9
  have _s12 : ¬p 33 := fun arg => h25 hm arg _s10
  exact h498 hm _s12 _s11 v2

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15,7] := by
  intro v0 v1
  have _s0 : ¬p 48 := fun arg => h529 hm arg
  have _s1 : ¬p 35 := fun arg => h30 hm arg v1
  have _s2 : p 2 := Classical.byContradiction (fun arg => h640 hm arg _s1)
  have _s3 : ¬p 16 := fun arg => h112 hm _s0 _s2 arg
  have _s4 : ¬p 43 := fun arg => h76 hm arg _s3
  have _s5 : p 39 := Classical.byContradiction (fun arg => h501 hm arg _s2)
  have _s6 : ¬p 13 := fun arg => h502 hm arg _s5
  have _s7 : ¬p 46 := fun arg => h84 hm arg v1
  have _s8 : ¬p 40 := fun arg => h55 hm arg v0
  have _s9 : ¬p 44 := fun arg => h79 hm arg v0
  have _s10 : ¬p 45 := fun arg => h98 hm arg _s6 _s4 _s9 _s7
  have _s11 : ¬p 4 := fun arg => h641 hm arg _s10 _s1
  have _s12 : ¬p 34 := fun arg => h27 hm arg _s11
  have _s13 : ¬p 42 := fun arg => h60 hm arg _s11
  have _s14 : p 33 := Classical.byContradiction (fun arg => h498 hm arg _s12 _s1)
  have _s15 : ¬p 41 := fun arg => h68 hm arg _s6 _s8 _s13
  have _s16 : ¬p 3 := fun arg => h25 hm _s14 arg
  have _s17 : ¬p 12 := fun arg => h59 hm _s15 _s2 arg
  have _s18 : p 38 := Classical.byContradiction (fun arg => h51 hm _s5 _s16 arg)
  exact h43 hm _s18 _s17

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h529 hm arg
  have _s1 : ¬p 49 := fun arg => h530 hm arg
  have _s2 : ¬p 35 := fun arg => h30 hm arg v0
  have _s3 : ¬p 46 := fun arg => h84 hm arg v0
  have _s4 : p 2 := Classical.byContradiction (fun arg => h640 hm arg _s2)
  have _s5 : ¬p 16 := fun arg => h112 hm _s0 _s4 arg
  have _s6 : ¬p 43 := fun arg => h76 hm arg _s5
  have _s7 : p 14 := Classical.byContradiction (fun arg => h642 hm arg v0)
  have _s8 : ¬p 4 := fun arg => h115 hm _s1 arg _s7
  have _s9 : p 44 := Classical.byContradiction (fun arg => h80 hm arg _s4 _s7)
  have _s10 : ¬p 34 := fun arg => h27 hm arg _s8
  have _s11 : ¬p 45 := fun arg => h81 hm arg _s8
  have _s12 : p 3 := Classical.byContradiction (fun arg => h92 hm _s9 arg _s6 _s11 _s3)
  have _s13 : p 33 := Classical.byContradiction (fun arg => h498 hm arg _s10 _s2)
  exact h25 hm _s13 _s12

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h643 hm arg)
  exact h511 hm v0 _s0

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h643 hm arg)
  have _s1 : ¬p 50 := fun arg => h531 hm arg
  exact h118 hm _s1 _s0 v0

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h643 hm arg)
  have _s1 : ¬p 80 := fun arg => h603 hm arg
  exact h388 hm _s1 _s0 v0

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h643 hm arg)
  exact h628 hm v0 _s0

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h644 hm arg)
  exact h514 hm v0 _s0

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h645 hm arg
  exact h9 hm v0 _s0

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h645 hm arg
  exact h43 hm v0 _s0

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h645 hm arg
  exact h58 hm v0 _s0

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h645 hm arg
  exact h82 hm v0 _s0

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h645 hm arg
  exact h165 hm v0 _s0

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h646 hm arg
  exact h15 hm v0 _s0

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h646 hm arg
  exact h243 hm v0 _s0

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h646 hm arg
  exact h291 hm v0 _s0

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h646 hm arg
  exact h339 hm v0 _s0

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h646 hm arg
  exact h432 hm v0 _s0

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 89 := Classical.byContradiction (fun arg => h647 hm arg)
  have _s1 : ¬p 90 := fun arg => h634 hm arg
  exact h481 hm _s0 v0 _s1

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h659 hm arg)
  exact h31 hm v0 _s0

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h659 hm arg)
  exact h515 hm _s0 v0

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h659 hm arg)
  exact h516 hm _s0 v0

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : ¬p 35 := fun arg => h660 hm arg
  exact h640 hm v0 _s0

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 35 := fun arg => h660 hm arg
  have _s1 : ¬p 45 := fun arg => h652 hm arg
  exact h641 hm v0 _s1 _s0

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 43 := fun arg => h661 hm arg
  exact h510 hm _s0 v0

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 44 := fun arg => h662 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h663 hm arg)
  exact h80 hm _s0 _s1 v0

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h663 hm arg)
  exact h501 hm v0 _s0

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h663 hm arg)
  exact h614 hm v0 _s0

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h664 hm arg
  exact h3 hm v0 _s0

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h664 hm arg
  exact h27 hm v0 _s0

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h664 hm arg
  exact h60 hm v0 _s0

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h664 hm arg
  exact h158 hm v0 _s0

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h664 hm arg
  exact h248 hm v0 _s0

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h664 hm arg
  exact h454 hm v0 _s0

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h665 hm arg
  exact h207 hm v0 _s0

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h665 hm arg
  exact h255 hm v0 _s0

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h666 hm arg
  exact h10 hm v0 _s0

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h666 hm arg
  exact h55 hm v0 _s0

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h666 hm arg
  exact h162 hm v0 _s0

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h666 hm arg
  exact h210 hm v0 _s0

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h667 hm arg)
  have _s1 : ¬p 38 := fun arg => h650 hm arg
  exact h51 hm _s0 v0 _s1

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 82 := Classical.byContradiction (fun arg => h668 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h659 hm arg)
  exact h446 hm _s1 v0 _s0

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h670 hm arg
  have _s1 : ¬p 35 := fun arg => h660 hm arg
  exact h498 hm v0 _s0 _s1

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h681 hm arg)
  exact h617 hm _s0 v0

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 33 := Classical.byContradiction (fun arg => h683 hm arg)
  have _s1 : p 3 := Classical.byContradiction (fun arg => h681 hm arg)
  exact h25 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h685 hm)

theorem decoded : (numeric data).relabel (decode 4 10) = specification 4 10 [] := by rfl

theorem covered : (specification 4 10 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 10) unsat

#print axioms covered

end Green28R06.Pair04x10

