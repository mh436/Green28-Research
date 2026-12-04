import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x15

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [2],
   [8],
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
   [10],
   [40]]

private def chunk1 : List (List Int) :=
  [[-41,1],
   [-41,-2],
   [41,-1,2],
   [-42,3],
   [-42,-4],
   [42,-3,4],
   [-43,5],
   [-43,-6],
   [43,-5,6],
   [-44,7],
   [-44,-8],
   [44,-7,8],
   [41,42,43,44],
   [-45,1],
   [-45,9],
   [45,-1,-9],
   [-45,2],
   [-45,10],
   [-46,1],
   [-46,11],
   [46,-1,-11],
   [-47,3],
   [-47,9],
   [47,-3,-9]]

private def chunk2 : List (List Int) :=
  [[-46,2,47],
   [-46,12,47],
   [-2,-12,-47],
   [-47,4,46],
   [-47,10,46],
   [-4,-10,-46],
   [-48,1],
   [-48,13],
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
   [-50,6,48,49]]

private def chunk3 : List (List Int) :=
  [[-50,10,48,49],
   [-6,-10,-48],
   [-6,-10,-49],
   [-51,1],
   [-51,15],
   [51,-1,-15],
   [-52,3],
   [-52,13],
   [52,-3,-13],
   [-53,5],
   [-53,11],
   [53,-5,-11],
   [-54,7],
   [-54,9],
   [54,-7,-9],
   [-51,2,52,53,54],
   [-51,16,52,53,54],
   [-2,-16,-52],
   [-2,-16,-53],
   [-2,-16,-54],
   [-52,4,51,53,54],
   [-52,14,51,53,54],
   [-4,-14,-51],
   [-4,-14,-53]]

private def chunk4 : List (List Int) :=
  [[-4,-14,-54],
   [-53,6,51,52,54],
   [-53,12,51,52,54],
   [-6,-12,-51],
   [-6,-12,-52],
   [-6,-12,-54],
   [-54,8,51,52,53],
   [-54,10,51,52,53],
   [-8,-10,-51],
   [-8,-10,-52],
   [-8,-10,-53],
   [-55,1],
   [-55,17],
   [55,-1,-17],
   [-56,3],
   [-56,15],
   [56,-3,-15],
   [-57,5],
   [-57,13],
   [57,-5,-13],
   [-58,7],
   [-58,11],
   [58,-7,-11],
   [-55,2,56,57,58]]

private def chunk5 : List (List Int) :=
  [[-55,18,56,57,58],
   [-2,-18,-56],
   [-2,-18,-57],
   [-2,-18,-58],
   [-56,4,55,57,58],
   [-56,16,55,57,58],
   [-4,-16,-55],
   [-4,-16,-57],
   [-4,-16,-58],
   [-57,6,55,56,58],
   [-57,14,55,56,58],
   [-6,-14,-55],
   [-6,-14,-56],
   [-6,-14,-58],
   [-58,8,55,56,57],
   [-58,12,55,56,57],
   [-8,-12,-55],
   [-8,-12,-56],
   [-8,-12,-57],
   [-59,1],
   [-59,19],
   [59,-1,-19],
   [-60,3],
   [-60,17]]

private def chunk6 : List (List Int) :=
  [[60,-3,-17],
   [-61,5],
   [-61,15],
   [61,-5,-15],
   [-62,7],
   [-62,13],
   [62,-7,-13],
   [-59,2,60,61,62],
   [-59,20,60,61,62],
   [-2,-20,-60],
   [-2,-20,-61],
   [-2,-20,-62],
   [-60,4,59,61,62],
   [-60,18,59,61,62],
   [-4,-18,-59],
   [-4,-18,-61],
   [-4,-18,-62],
   [-61,6,59,60,62],
   [-61,16,59,60,62],
   [-6,-16,-59],
   [-6,-16,-60],
   [-6,-16,-62],
   [-62,8,59,60,61],
   [-62,14,59,60,61]]

private def chunk7 : List (List Int) :=
  [[-8,-14,-59],
   [-8,-14,-60],
   [-8,-14,-61],
   [-63,1],
   [-63,21],
   [63,-1,-21],
   [-64,3],
   [-64,19],
   [64,-3,-19],
   [-65,5],
   [-65,17],
   [65,-5,-17],
   [-66,7],
   [-66,15],
   [66,-7,-15],
   [-63,2,64,65,66],
   [-63,22,64,65,66],
   [-2,-22,-64],
   [-2,-22,-65],
   [-2,-22,-66],
   [-64,4,63,65,66],
   [-64,20,63,65,66],
   [-4,-20,-63],
   [-4,-20,-65]]

private def chunk8 : List (List Int) :=
  [[-4,-20,-66],
   [-65,6,63,64,66],
   [-65,18,63,64,66],
   [-6,-18,-63],
   [-6,-18,-64],
   [-6,-18,-66],
   [-66,8,63,64,65],
   [-66,16,63,64,65],
   [-8,-16,-63],
   [-8,-16,-64],
   [-8,-16,-65],
   [-67,1],
   [-67,23],
   [67,-1,-23],
   [-68,3],
   [-68,21],
   [68,-3,-21],
   [-69,5],
   [-69,19],
   [69,-5,-19],
   [-70,7],
   [-70,17],
   [70,-7,-17],
   [-67,2,68,69,70]]

private def chunk9 : List (List Int) :=
  [[-67,24,68,69,70],
   [-2,-24,-68],
   [-2,-24,-69],
   [-2,-24,-70],
   [-68,4,67,69,70],
   [-68,22,67,69,70],
   [-4,-22,-67],
   [-4,-22,-69],
   [-4,-22,-70],
   [-69,6,67,68,70],
   [-69,20,67,68,70],
   [-6,-20,-67],
   [-6,-20,-68],
   [-6,-20,-70],
   [-70,8,67,68,69],
   [-70,18,67,68,69],
   [-8,-18,-67],
   [-8,-18,-68],
   [-8,-18,-69],
   [-71,1],
   [-71,25],
   [71,-1,-25],
   [-72,3],
   [-72,23]]

private def chunk10 : List (List Int) :=
  [[72,-3,-23],
   [-73,5],
   [-73,21],
   [73,-5,-21],
   [-74,7],
   [-74,19],
   [74,-7,-19],
   [-71,2,72,73,74],
   [-71,26,72,73,74],
   [-2,-26,-72],
   [-2,-26,-73],
   [-2,-26,-74],
   [-72,4,71,73,74],
   [-72,24,71,73,74],
   [-4,-24,-71],
   [-4,-24,-73],
   [-4,-24,-74],
   [-73,6,71,72,74],
   [-73,22,71,72,74],
   [-6,-22,-71],
   [-6,-22,-72],
   [-6,-22,-74],
   [-74,8,71,72,73],
   [-74,20,71,72,73]]

private def chunk11 : List (List Int) :=
  [[-8,-20,-71],
   [-8,-20,-72],
   [-8,-20,-73],
   [-75,1],
   [-75,27],
   [75,-1,-27],
   [-76,3],
   [-76,25],
   [76,-3,-25],
   [-77,5],
   [-77,23],
   [77,-5,-23],
   [-78,7],
   [-78,21],
   [78,-7,-21],
   [-75,2,76,77,78],
   [-75,28,76,77,78],
   [-2,-28,-76],
   [-2,-28,-77],
   [-2,-28,-78],
   [-76,4,75,77,78],
   [-76,26,75,77,78],
   [-4,-26,-75],
   [-4,-26,-77]]

private def chunk12 : List (List Int) :=
  [[-4,-26,-78],
   [-77,6,75,76,78],
   [-77,24,75,76,78],
   [-6,-24,-75],
   [-6,-24,-76],
   [-6,-24,-78],
   [-78,8,75,76,77],
   [-78,22,75,76,77],
   [-8,-22,-75],
   [-8,-22,-76],
   [-8,-22,-77],
   [-79,1],
   [-79,29],
   [79,-1,-29],
   [-80,3],
   [-80,27],
   [80,-3,-27],
   [-81,5],
   [-81,25],
   [81,-5,-25],
   [-82,7],
   [-82,23],
   [82,-7,-23],
   [-79,2,80,81,82]]

private def chunk13 : List (List Int) :=
  [[-79,30,80,81,82],
   [-2,-30,-80],
   [-2,-30,-81],
   [-2,-30,-82],
   [-80,4,79,81,82],
   [-80,28,79,81,82],
   [-4,-28,-79],
   [-4,-28,-81],
   [-4,-28,-82],
   [-81,6,79,80,82],
   [-81,26,79,80,82],
   [-6,-26,-79],
   [-6,-26,-80],
   [-6,-26,-82],
   [-82,8,79,80,81],
   [-82,24,79,80,81],
   [-8,-24,-79],
   [-8,-24,-80],
   [-8,-24,-81],
   [-83,1],
   [-83,31],
   [83,-1,-31],
   [-84,3],
   [-84,29]]

private def chunk14 : List (List Int) :=
  [[84,-3,-29],
   [-85,5],
   [-85,27],
   [85,-5,-27],
   [-86,7],
   [-86,25],
   [86,-7,-25],
   [-83,2,84,85,86],
   [-83,32,84,85,86],
   [-2,-32,-84],
   [-2,-32,-85],
   [-2,-32,-86],
   [-84,4,83,85,86],
   [-84,30,83,85,86],
   [-4,-30,-83],
   [-4,-30,-85],
   [-4,-30,-86],
   [-85,6,83,84,86],
   [-85,28,83,84,86],
   [-6,-28,-83],
   [-6,-28,-84],
   [-6,-28,-86],
   [-86,8,83,84,85],
   [-86,26,83,84,85]]

private def chunk15 : List (List Int) :=
  [[-8,-26,-83],
   [-8,-26,-84],
   [-8,-26,-85],
   [-87,1],
   [-87,33],
   [87,-1,-33],
   [-88,3],
   [-88,31],
   [88,-3,-31],
   [-89,5],
   [-89,29],
   [89,-5,-29],
   [-90,7],
   [-90,27],
   [90,-7,-27],
   [-87,2,88,89,90],
   [-87,34,88,89,90],
   [-2,-34,-88],
   [-2,-34,-89],
   [-2,-34,-90],
   [-88,4,87,89,90],
   [-88,32,87,89,90],
   [-4,-32,-87],
   [-4,-32,-89]]

private def chunk16 : List (List Int) :=
  [[-4,-32,-90],
   [-89,6,87,88,90],
   [-89,30,87,88,90],
   [-6,-30,-87],
   [-6,-30,-88],
   [-6,-30,-90],
   [-90,8,87,88,89],
   [-90,28,87,88,89],
   [-8,-28,-87],
   [-8,-28,-88],
   [-8,-28,-89],
   [-91,1],
   [-91,35],
   [91,-1,-35],
   [-92,3],
   [-92,33],
   [92,-3,-33],
   [-93,5],
   [-93,31],
   [93,-5,-31],
   [-94,7],
   [-94,29],
   [94,-7,-29],
   [-91,2,92,93,94]]

private def chunk17 : List (List Int) :=
  [[-91,36,92,93,94],
   [-2,-36,-92],
   [-2,-36,-93],
   [-2,-36,-94],
   [-92,4,91,93,94],
   [-92,34,91,93,94],
   [-4,-34,-91],
   [-4,-34,-93],
   [-4,-34,-94],
   [-93,6,91,92,94],
   [-93,32,91,92,94],
   [-6,-32,-91],
   [-6,-32,-92],
   [-6,-32,-94],
   [-94,8,91,92,93],
   [-94,30,91,92,93],
   [-8,-30,-91],
   [-8,-30,-92],
   [-8,-30,-93],
   [-95,1],
   [-95,37],
   [95,-1,-37],
   [-96,3],
   [-96,35]]

private def chunk18 : List (List Int) :=
  [[96,-3,-35],
   [-97,5],
   [-97,33],
   [97,-5,-33],
   [-98,7],
   [-98,31],
   [98,-7,-31],
   [-95,2,96,97,98],
   [-95,38,96,97,98],
   [-2,-38,-96],
   [-2,-38,-97],
   [-2,-38,-98],
   [-96,4,95,97,98],
   [-96,36,95,97,98],
   [-4,-36,-95],
   [-4,-36,-97],
   [-4,-36,-98],
   [-97,6,95,96,98],
   [-97,34,95,96,98],
   [-6,-34,-95],
   [-6,-34,-96],
   [-6,-34,-98],
   [-98,8,95,96,97],
   [-98,32,95,96,97]]

private def chunk19 : List (List Int) :=
  [[-8,-32,-95],
   [-8,-32,-96],
   [-8,-32,-97],
   [-99,1],
   [-99,39],
   [99,-1,-39],
   [-100,3],
   [-100,37],
   [100,-3,-37],
   [-101,5],
   [-101,35],
   [101,-5,-35],
   [-102,7],
   [-102,33],
   [102,-7,-33],
   [-99,2,100,101,102],
   [-99,40,100,101,102],
   [-2,-40,-100],
   [-2,-40,-101],
   [-2,-40,-102],
   [-100,4,99,101,102],
   [-100,38,99,101,102],
   [-4,-38,-99],
   [-4,-38,-101]]

private def chunk20 : List (List Int) :=
  [[-4,-38,-102],
   [-101,6,99,100,102],
   [-101,36,99,100,102],
   [-6,-36,-99],
   [-6,-36,-100],
   [-6,-36,-102],
   [-102,8,99,100,101],
   [-102,34,99,100,101],
   [-8,-34,-99],
   [-8,-34,-100],
   [-8,-34,-101],
   [-103,3],
   [-103,39],
   [103,-3,-39],
   [-104,5],
   [-104,37],
   [104,-5,-37],
   [-105,7],
   [-105,35],
   [105,-7,-35],
   [-103,4,104,105],
   [-103,40,104,105],
   [-4,-40,-104],
   [-4,-40,-105]]

private def chunk21 : List (List Int) :=
  [[-104,6,103,105],
   [-104,38,103,105],
   [-6,-38,-103],
   [-6,-38,-105],
   [-105,8,103,104],
   [-105,36,103,104],
   [-8,-36,-103],
   [-8,-36,-104],
   [-106,5],
   [-106,39],
   [106,-5,-39],
   [-107,7],
   [-107,37],
   [107,-7,-37],
   [-106,6,107],
   [-106,40,107],
   [-6,-40,-107],
   [-107,8,106],
   [-107,38,106],
   [-8,-38,-106],
   [-108,7],
   [-108,39],
   [108,-7,-39],
   [-108,8]]

private def chunk22 : List (List Int) :=
  [[-108,40]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-2] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,3] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-4] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,5] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-6] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-8] := hm 1 10 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,43,44] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-9] := hm 1 15 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,11] := hm 1 19 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-11] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3,-9] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-47] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,4,46] := hm 2 3 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-46] := hm 2 5 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,13] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-13] := hm 2 8 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-11] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,5] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5,-9] := hm 2 14 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-49] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-50] := hm 2 18 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,12,48,50] := hm 2 20 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-48] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-49] := hm 3 2 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-15] := hm 3 5 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-13] := hm 3 8 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5,-11] := hm 3 11 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7,-9] := hm 3 14 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-52] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-53] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-54] := hm 3 19 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-54] := hm 4 0 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-54] := hm 4 5 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-51] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-52] := hm 4 9 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-53] := hm 4 10 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-17] := hm 4 13 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,15] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,5] := hm 4 17 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7,-11] := hm 4 22 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,18,56,57,58] := hm 5 0 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-57] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-58] := hm 5 3 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,56,58] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,14,55,56,58] := hm 5 10 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,12,55,56,57] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-55] := hm 5 16 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-57] := hm 5 18 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-19] := hm 5 21 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,15] := hm 6 2 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,13] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-13] := hm 6 6 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,20,60,61,62] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-60] := hm 6 9 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-62] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,59,61,62] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,18,59,61,62] := hm 6 13 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,14,59,60,61] := hm 6 23 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-59] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-60] := hm 7 1 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-21] := hm 7 5 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,5] := hm 7 9 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,15] := hm 7 13 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,64,65,66] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-64] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-65] := hm 7 18 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,65,66] := hm 7 20 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,20,63,65,66] := hm 7 21 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,64,66] := hm 8 1 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,63,64,66] := hm 8 2 _ rfl

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-23] := hm 8 13 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,5] := hm 8 17 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-7,-17] := hm 8 22 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-68] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-69] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-70] := hm 9 3 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-67] := hm 9 16 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-68] := hm 9 17 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-69] := hm 9 18 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-25] := hm 9 21 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,5] := hm 10 1 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-7,-19] := hm 10 6 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-72] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-73] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-74] := hm 10 11 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-71] := hm 11 0 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-72] := hm 11 1 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-73] := hm 11 2 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-1,-27] := hm 11 5 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,5] := hm 11 9 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-7,-21] := hm 11 14 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-76] := hm 11 17 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-77] := hm 11 18 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-78] := hm 11 19 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-75] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-76] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-77] := hm 12 10 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-1,-29] := hm 12 13 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,5] := hm 12 17 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-7,-23] := hm 12 22 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 13 1 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-81] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 13 3 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-79] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-80] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-81] := hm 13 18 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-1,-31] := hm 13 21 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,5] := hm 14 1 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-7,-25] := hm 14 6 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 14 9 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-85] := hm 14 10 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-86] := hm 14 11 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-83] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-84] := hm 15 1 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-85] := hm 15 2 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,33] := hm 15 4 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-1,-33] := hm 15 5 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,5] := hm 15 9 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-7,-27] := hm 15 14 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 15 17 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 15 18 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 15 19 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-87] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-88] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-89] := hm 16 10 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-1,-35] := hm 16 13 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,33] := hm 16 15 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,5] := hm 16 17 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-7,-29] := hm 16 22 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-92] := hm 17 1 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-93] := hm 17 2 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-94] := hm 17 3 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-91] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-92] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-93] := hm 17 18 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,37] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-1,-37] := hm 17 21 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,33] := hm 18 2 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-7,-31] := hm 18 6 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-96] := hm 18 9 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-97] := hm 18 10 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-98] := hm 18 11 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-95] := hm 19 0 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-96] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-97] := hm 19 2 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-1,-39] := hm 19 5 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-3,-37] := hm 19 8 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-5,-35] := hm 19 11 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-7,-33] := hm 19 14 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-100] := hm 19 17 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-101] := hm 19 18 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-102] := hm 19 19 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-99] := hm 19 22 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-99] := hm 20 3 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,3] := hm 20 11 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-3,-39] := hm 20 13 _ rfl

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,37] := hm 20 15 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-5,-37] := hm 20 16 _ rfl

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,35] := hm 20 18 _ rfl

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-7,-35] := hm 20 19 _ rfl

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,4,104,105] := hm 20 20 _ rfl

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-104] := hm 20 22 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-105] := hm 20 23 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,6,103,105] := hm 21 0 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-103] := hm 21 6 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-104] := hm 21 7 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,5] := hm 21 8 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-5,-39] := hm 21 10 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,37] := hm 21 12 _ rfl

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-7,-37] := hm 21 13 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,6,107] := hm 21 14 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-107] := hm 21 16 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-106] := hm 21 19 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-7,-39] := hm 21 22 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h7 hm _s0 v0

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h22 hm _s0 v0

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h26 hm v0 _s0

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h35 hm v0 _s0

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,43] := by
  intro v0 v1
  have _s0 : ¬p 40 := fun arg => h534 hm arg
  have _s1 : ¬p 43 := fun arg => h535 hm arg
  exact h37 hm _s0 v0 v1 _s1

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h532 hm arg)
  exact h40 hm v0 _s0 _s1

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h45 hm v0 _s0 v1

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h532 hm arg)
  exact h48 hm v0 v1 _s0

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h51 hm _s0 v0 v1

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h532 hm arg)
  exact h63 hm v0 v1 _s0

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h66 hm _s0 v0 v1

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h67 hm _s0 v0 v1

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-48] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h74 hm v0 _s0 v1

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-49] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h75 hm v0 _s0 v1

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h532 hm arg)
  exact h87 hm v0 _s0 _s1

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h90 hm _s0 v0 v1

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h91 hm _s0 v0 v1

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 53 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h92 hm _s0 v0 _s1

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 53 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h97 hm v0 v1 _s0

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 53 := Classical.byContradiction (fun arg => h549 hm arg)
  exact h102 hm v0 v1 _s0

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h105 hm _s0 _s1 v0

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 50 := fun arg => h555 hm arg
  exact h548 hm _s0 v0

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h106 hm _s0 _s1 v0

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h107 hm _s0 _s1 v0

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h556 hm arg
  exact h112 hm v0 _s0

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h119 hm v0 _s0 v1

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,18,57,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h560 hm arg
  exact h121 hm v0 v1 _s0 v2 v3

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h123 hm _s0 v0 v1

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h124 hm _s0 v0 v1

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h560 hm arg
  exact h130 hm v0 v1 v2 _s0 v3

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,14,55,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h560 hm arg
  exact h131 hm v0 v1 v2 _s0 v3

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,12,55,57] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h560 hm arg
  exact h136 hm v0 v1 v2 _s0 v3

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-55] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-57] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h139 hm _s0 v0 v1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h142 hm v0 _s0 v1

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h556 hm arg
  exact h147 hm v0 _s0

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h151 hm v0 _s0 v1

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,20,60,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 60 := fun arg => h571 hm arg
  exact h153 hm v0 v1 v2 _s0 v3

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h154 hm _s0 v0 v1

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h156 hm _s0 v0 v1

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,59,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 60 := fun arg => h571 hm arg
  exact h157 hm v0 v1 v2 _s0 v3

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,18,59,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 60 := fun arg => h571 hm arg
  exact h158 hm v0 v1 v2 _s0 v3

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,14,59,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 60 := fun arg => h571 hm arg
  exact h168 hm v0 v1 v2 v3 _s0

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-59] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h169 hm _s0 v0 v1

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-60] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h170 hm _s0 v0 v1

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h174 hm v0 _s0 v1

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h556 hm arg
  exact h182 hm v0 _s0

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,64,65] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h185 hm v0 v1 v2 v3 _s0

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,65] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h189 hm v0 v1 v2 v3 _s0

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,20,63,65] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h190 hm v0 v1 v2 v3 _s0

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h194 hm v0 v1 v2 v3 _s0

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,63,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h195 hm v0 v1 v2 v3 _s0

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h206 hm v0 _s0 v1

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h215 hm v0 _s0 v1

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h218 hm _s0 v0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h219 hm _s0 v0 v1

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h220 hm _s0 v0 v1

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-67] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h233 hm _s0 v0 v1

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-68] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h234 hm _s0 v0 v1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-69] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h235 hm _s0 v0 v1

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h238 hm v0 _s0 v1

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h247 hm v0 _s0 v1

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h252 hm _s0 v0 v1

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-71] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h265 hm _s0 v0 v1

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-72] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h266 hm _s0 v0 v1

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h267 hm _s0 v0 v1

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h270 hm v0 _s0 v1

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h279 hm v0 _s0 v1

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h282 hm _s0 v0 v1

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h283 hm _s0 v0 v1

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h284 hm _s0 v0 v1

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-75] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h297 hm _s0 v0 v1

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-76] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h298 hm _s0 v0 v1

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-77] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h299 hm _s0 v0 v1

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h302 hm v0 _s0 v1

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h311 hm v0 _s0 v1

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h314 hm _s0 v0 v1

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h315 hm _s0 v0 v1

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h316 hm _s0 v0 v1

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-79] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-80] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-81] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h334 hm v0 _s0 v1

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h343 hm v0 _s0 v1

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h346 hm _s0 v0 v1

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h347 hm _s0 v0 v1

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h348 hm _s0 v0 v1

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-83] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h361 hm _s0 v0 v1

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-84] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h362 hm _s0 v0 v1

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-85] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h363 hm _s0 v0 v1

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h366 hm v0 _s0 v1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h375 hm v0 _s0 v1

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h378 hm _s0 v0 v1

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h379 hm _s0 v0 v1

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h380 hm _s0 v0 v1

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-87] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h393 hm _s0 v0 v1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-88] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h394 hm _s0 v0 v1

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-89] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h395 hm _s0 v0 v1

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h398 hm v0 _s0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-29] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h407 hm v0 _s0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h410 hm _s0 v0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h411 hm _s0 v0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h412 hm _s0 v0 v1

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-91] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-92] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-93] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  exact h430 hm v0 _s0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-31] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h439 hm v0 _s0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h442 hm _s0 v0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h443 hm _s0 v0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h444 hm _s0 v0 v1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-95] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h457 hm _s0 v0 v1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-96] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h458 hm _s0 v0 v1

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-97] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h459 hm _s0 v0 v1

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h530 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h533 hm arg)
  exact h462 hm v0 _s0 _s1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-33] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h471 hm v0 _s0 v1

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h474 hm _s0 _s1 v0

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h475 hm _s0 _s1 v0

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h476 hm _s0 _s1 v0

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 101 := fun arg => h658 hm arg
  exact h655 hm _s0 v0

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h659 hm arg
  exact h19 hm v0 _s0

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h659 hm arg
  exact h365 hm v0 _s0

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h659 hm arg
  exact h400 hm v0 _s0

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h659 hm arg
  exact h435 hm v0 _s0

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h654 hm arg)
  exact h479 hm v0 v1 _s0

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h654 hm arg)
  exact h484 hm v0 v1 _s0

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-3] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h533 hm arg)
  exact h494 hm v0 v1 _s0

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-35] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h500 hm v0 _s0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-104] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h503 hm v0 _s0 v1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-105] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h504 hm v0 _s0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-103] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h511 hm _s0 v0 v1

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-104] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h512 hm _s0 v0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-5] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h533 hm arg)
  exact h515 hm v0 v1 _s0

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-37] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h518 hm v0 _s0 v1

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-107] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h521 hm v0 _s0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-106] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h524 hm _s0 v0 v1

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h531 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h533 hm arg)
  exact h527 hm v0 _s0 _s1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 99 := fun arg => h656 hm arg
  have _s1 : ¬p 100 := fun arg => h657 hm arg
  have _s2 : p 36 := Classical.byContradiction (fun arg => h517 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h674 hm arg v0
  have _s4 : ¬p 2 := fun arg => h465 hm _s0 arg _s2
  have _s5 : ¬p 41 := fun arg => h28 hm arg _s4
  have _s6 : ¬p 102 := fun arg => h492 hm arg _s4
  have _s7 : p 42 := Classical.byContradiction (fun arg => h536 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h31 hm _s7 arg)
  have _s9 : ¬p 34 := fun arg => h468 hm _s1 _s8 arg
  have _s10 : p 103 := Classical.byContradiction (fun arg => h497 hm arg _s8 _s2)
  have _s11 : ¬p 104 := fun arg => h499 hm arg _s9
  exact h505 hm _s10 _s3 _s6 _s11

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 106 := fun arg => h677 hm arg
  exact h673 hm _s0 v0

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h678 hm arg
  exact h21 hm v0 _s0

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h678 hm arg
  exact h429 hm v0 _s0

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h678 hm arg
  exact h496 hm v0 _s0

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 106 := fun arg => h677 hm arg
  have _s1 : ¬p 52 := fun arg => h558 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h513 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h519 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h84 hm _s1 _s2 arg
  have _s5 : ¬p 42 := fun arg => h32 hm arg _s3
  have _s6 : ¬p 45 := fun arg => h44 hm arg _s4
  have _s7 : p 41 := Classical.byContradiction (fun arg => h536 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h28 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h29 hm _s7 arg
  have _s10 : p 46 := Classical.byContradiction (fun arg => h539 hm arg _s8)
  exact h52 hm _s10 _s9 _s6

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 105 := fun arg => h682 hm arg
  exact h672 hm _s0 v0

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h3 hm v0 _s0

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h31 hm v0 _s0

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h61 hm v0 _s0

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h114 hm v0 _s0

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h178 hm v0 _s0

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h210 hm v0 _s0

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h242 hm v0 _s0

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h274 hm v0 _s0

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h306 hm v0 _s0

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h338 hm v0 _s0

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h370 hm v0 _s0

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h683 hm arg
  exact h402 hm v0 _s0

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h685 hm arg
  exact h536 hm v0 _s0

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h696 hm arg)
  exact h28 hm _s0 v0

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h696 hm arg)
  exact h29 hm _s0 v0

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h697 hm arg)
  exact h539 hm v0 _s0

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h697 hm arg)
  have _s1 : ¬p 51 := fun arg => h557 hm arg
  exact h81 hm _s1 _s0 v0

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h697 hm arg)
  exact h666 hm v0 _s0

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h699 hm arg)
  exact h540 hm v0 _s0

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h699 hm arg)
  have _s1 : ¬p 3 := fun arg => h698 hm arg
  exact h52 hm _s0 _s1 v0

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h700 hm arg
  exact h9 hm v0 _s0

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h700 hm arg
  exact h56 hm v0 _s0

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h700 hm arg
  exact h150 hm v0 _s0

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 102 := Classical.byContradiction (fun arg => h701 hm arg)
  exact h670 hm v0 _s0

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105] := by
  intro v0
  have _s0 : p 102 := Classical.byContradiction (fun arg => h701 hm arg)
  have _s1 : ¬p 103 := fun arg => h681 hm arg
  have _s2 : ¬p 3 := fun arg => h698 hm arg
  exact h501 hm _s0 _s2 _s1 v0

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h702 hm arg
  have _s1 : ¬p 47 := fun arg => h705 hm arg
  have _s2 : ¬p 49 := fun arg => h686 hm arg
  exact h69 hm v0 _s0 _s1 _s2

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h44 hm _s0 v0

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 104 := Classical.byContradiction (fun arg => h708 hm arg)
  exact h499 hm _s0 v0

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 48 := fun arg => h709 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h710 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h697 hm arg)
  exact h60 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h712 hm)

theorem decoded : (numeric data).relabel (decode 3 15) = specification 3 15 [] := by rfl

theorem covered : (specification 3 15 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 15) unsat

#print axioms covered

end Green28R06.Pair03x15

