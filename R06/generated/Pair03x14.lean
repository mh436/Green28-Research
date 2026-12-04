import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x14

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
   [10],
   [38],
   [-39,1]]

private def chunk1 : List (List Int) :=
  [[-39,-2],
   [39,-1,2],
   [-40,3],
   [-40,-4],
   [40,-3,4],
   [-41,5],
   [-41,-6],
   [41,-5,6],
   [-42,7],
   [-42,-8],
   [42,-7,8],
   [39,40,41,42],
   [-43,1],
   [-43,9],
   [43,-1,-9],
   [-43,2],
   [-43,10],
   [-44,1],
   [-44,11],
   [44,-1,-11],
   [-45,3],
   [-45,9],
   [45,-3,-9],
   [-44,2,45]]

private def chunk2 : List (List Int) :=
  [[-44,12,45],
   [-2,-12,-45],
   [-45,4,44],
   [-45,10,44],
   [-4,-10,-44],
   [-46,1],
   [-46,13],
   [46,-1,-13],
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
   [-48,10,46,47]]

private def chunk3 : List (List Int) :=
  [[-6,-10,-46],
   [-6,-10,-47],
   [-49,1],
   [-49,15],
   [49,-1,-15],
   [-50,3],
   [-50,13],
   [50,-3,-13],
   [-51,5],
   [-51,11],
   [51,-5,-11],
   [-52,7],
   [-52,9],
   [52,-7,-9],
   [-49,2,50,51,52],
   [-49,16,50,51,52],
   [-2,-16,-50],
   [-2,-16,-51],
   [-2,-16,-52],
   [-50,4,49,51,52],
   [-50,14,49,51,52],
   [-4,-14,-49],
   [-4,-14,-51],
   [-4,-14,-52]]

private def chunk4 : List (List Int) :=
  [[-51,6,49,50,52],
   [-51,12,49,50,52],
   [-6,-12,-49],
   [-6,-12,-50],
   [-6,-12,-52],
   [-52,8,49,50,51],
   [-52,10,49,50,51],
   [-8,-10,-49],
   [-8,-10,-50],
   [-8,-10,-51],
   [-53,1],
   [-53,17],
   [53,-1,-17],
   [-54,3],
   [-54,15],
   [54,-3,-15],
   [-55,5],
   [-55,13],
   [55,-5,-13],
   [-56,7],
   [-56,11],
   [56,-7,-11],
   [-53,2,54,55,56],
   [-53,18,54,55,56]]

private def chunk5 : List (List Int) :=
  [[-2,-18,-54],
   [-2,-18,-55],
   [-2,-18,-56],
   [-54,4,53,55,56],
   [-54,16,53,55,56],
   [-4,-16,-53],
   [-4,-16,-55],
   [-4,-16,-56],
   [-55,6,53,54,56],
   [-55,14,53,54,56],
   [-6,-14,-53],
   [-6,-14,-54],
   [-6,-14,-56],
   [-56,8,53,54,55],
   [-56,12,53,54,55],
   [-8,-12,-53],
   [-8,-12,-54],
   [-8,-12,-55],
   [-57,1],
   [-57,19],
   [57,-1,-19],
   [-58,3],
   [-58,17],
   [58,-3,-17]]

private def chunk6 : List (List Int) :=
  [[-59,5],
   [-59,15],
   [59,-5,-15],
   [-60,7],
   [-60,13],
   [60,-7,-13],
   [-57,2,58,59,60],
   [-57,20,58,59,60],
   [-2,-20,-58],
   [-2,-20,-59],
   [-2,-20,-60],
   [-58,4,57,59,60],
   [-58,18,57,59,60],
   [-4,-18,-57],
   [-4,-18,-59],
   [-4,-18,-60],
   [-59,6,57,58,60],
   [-59,16,57,58,60],
   [-6,-16,-57],
   [-6,-16,-58],
   [-6,-16,-60],
   [-60,8,57,58,59],
   [-60,14,57,58,59],
   [-8,-14,-57]]

private def chunk7 : List (List Int) :=
  [[-8,-14,-58],
   [-8,-14,-59],
   [-61,1],
   [-61,21],
   [61,-1,-21],
   [-62,3],
   [-62,19],
   [62,-3,-19],
   [-63,5],
   [-63,17],
   [63,-5,-17],
   [-64,7],
   [-64,15],
   [64,-7,-15],
   [-61,2,62,63,64],
   [-61,22,62,63,64],
   [-2,-22,-62],
   [-2,-22,-63],
   [-2,-22,-64],
   [-62,4,61,63,64],
   [-62,20,61,63,64],
   [-4,-20,-61],
   [-4,-20,-63],
   [-4,-20,-64]]

private def chunk8 : List (List Int) :=
  [[-63,6,61,62,64],
   [-63,18,61,62,64],
   [-6,-18,-61],
   [-6,-18,-62],
   [-6,-18,-64],
   [-64,8,61,62,63],
   [-64,16,61,62,63],
   [-8,-16,-61],
   [-8,-16,-62],
   [-8,-16,-63],
   [-65,1],
   [-65,23],
   [65,-1,-23],
   [-66,3],
   [-66,21],
   [66,-3,-21],
   [-67,5],
   [-67,19],
   [67,-5,-19],
   [-68,7],
   [-68,17],
   [68,-7,-17],
   [-65,2,66,67,68],
   [-65,24,66,67,68]]

private def chunk9 : List (List Int) :=
  [[-2,-24,-66],
   [-2,-24,-67],
   [-2,-24,-68],
   [-66,4,65,67,68],
   [-66,22,65,67,68],
   [-4,-22,-65],
   [-4,-22,-67],
   [-4,-22,-68],
   [-67,6,65,66,68],
   [-67,20,65,66,68],
   [-6,-20,-65],
   [-6,-20,-66],
   [-6,-20,-68],
   [-68,8,65,66,67],
   [-68,18,65,66,67],
   [-8,-18,-65],
   [-8,-18,-66],
   [-8,-18,-67],
   [-69,1],
   [-69,25],
   [69,-1,-25],
   [-70,3],
   [-70,23],
   [70,-3,-23]]

private def chunk10 : List (List Int) :=
  [[-71,5],
   [-71,21],
   [71,-5,-21],
   [-72,7],
   [-72,19],
   [72,-7,-19],
   [-69,2,70,71,72],
   [-69,26,70,71,72],
   [-2,-26,-70],
   [-2,-26,-71],
   [-2,-26,-72],
   [-70,4,69,71,72],
   [-70,24,69,71,72],
   [-4,-24,-69],
   [-4,-24,-71],
   [-4,-24,-72],
   [-71,6,69,70,72],
   [-71,22,69,70,72],
   [-6,-22,-69],
   [-6,-22,-70],
   [-6,-22,-72],
   [-72,8,69,70,71],
   [-72,20,69,70,71],
   [-8,-20,-69]]

private def chunk11 : List (List Int) :=
  [[-8,-20,-70],
   [-8,-20,-71],
   [-73,1],
   [-73,27],
   [73,-1,-27],
   [-74,3],
   [-74,25],
   [74,-3,-25],
   [-75,5],
   [-75,23],
   [75,-5,-23],
   [-76,7],
   [-76,21],
   [76,-7,-21],
   [-73,2,74,75,76],
   [-73,28,74,75,76],
   [-2,-28,-74],
   [-2,-28,-75],
   [-2,-28,-76],
   [-74,4,73,75,76],
   [-74,26,73,75,76],
   [-4,-26,-73],
   [-4,-26,-75],
   [-4,-26,-76]]

private def chunk12 : List (List Int) :=
  [[-75,6,73,74,76],
   [-75,24,73,74,76],
   [-6,-24,-73],
   [-6,-24,-74],
   [-6,-24,-76],
   [-76,8,73,74,75],
   [-76,22,73,74,75],
   [-8,-22,-73],
   [-8,-22,-74],
   [-8,-22,-75],
   [-77,1],
   [-77,29],
   [77,-1,-29],
   [-78,3],
   [-78,27],
   [78,-3,-27],
   [-79,5],
   [-79,25],
   [79,-5,-25],
   [-80,7],
   [-80,23],
   [80,-7,-23],
   [-77,2,78,79,80],
   [-77,30,78,79,80]]

private def chunk13 : List (List Int) :=
  [[-2,-30,-78],
   [-2,-30,-79],
   [-2,-30,-80],
   [-78,4,77,79,80],
   [-78,28,77,79,80],
   [-4,-28,-77],
   [-4,-28,-79],
   [-4,-28,-80],
   [-79,6,77,78,80],
   [-79,26,77,78,80],
   [-6,-26,-77],
   [-6,-26,-78],
   [-6,-26,-80],
   [-80,8,77,78,79],
   [-80,24,77,78,79],
   [-8,-24,-77],
   [-8,-24,-78],
   [-8,-24,-79],
   [-81,1],
   [-81,31],
   [81,-1,-31],
   [-82,3],
   [-82,29],
   [82,-3,-29]]

private def chunk14 : List (List Int) :=
  [[-83,5],
   [-83,27],
   [83,-5,-27],
   [-84,7],
   [-84,25],
   [84,-7,-25],
   [-81,2,82,83,84],
   [-81,32,82,83,84],
   [-2,-32,-82],
   [-2,-32,-83],
   [-2,-32,-84],
   [-82,4,81,83,84],
   [-82,30,81,83,84],
   [-4,-30,-81],
   [-4,-30,-83],
   [-4,-30,-84],
   [-83,6,81,82,84],
   [-83,28,81,82,84],
   [-6,-28,-81],
   [-6,-28,-82],
   [-6,-28,-84],
   [-84,8,81,82,83],
   [-84,26,81,82,83],
   [-8,-26,-81]]

private def chunk15 : List (List Int) :=
  [[-8,-26,-82],
   [-8,-26,-83],
   [-85,1],
   [-85,33],
   [85,-1,-33],
   [-86,3],
   [-86,31],
   [86,-3,-31],
   [-87,5],
   [-87,29],
   [87,-5,-29],
   [-88,7],
   [-88,27],
   [88,-7,-27],
   [-85,2,86,87,88],
   [-85,34,86,87,88],
   [-2,-34,-86],
   [-2,-34,-87],
   [-2,-34,-88],
   [-86,4,85,87,88],
   [-86,32,85,87,88],
   [-4,-32,-85],
   [-4,-32,-87],
   [-4,-32,-88]]

private def chunk16 : List (List Int) :=
  [[-87,6,85,86,88],
   [-87,30,85,86,88],
   [-6,-30,-85],
   [-6,-30,-86],
   [-6,-30,-88],
   [-88,8,85,86,87],
   [-88,28,85,86,87],
   [-8,-28,-85],
   [-8,-28,-86],
   [-8,-28,-87],
   [-89,1],
   [-89,35],
   [89,-1,-35],
   [-90,3],
   [-90,33],
   [90,-3,-33],
   [-91,5],
   [-91,31],
   [91,-5,-31],
   [-92,7],
   [-92,29],
   [92,-7,-29],
   [-89,2,90,91,92],
   [-89,36,90,91,92]]

private def chunk17 : List (List Int) :=
  [[-2,-36,-90],
   [-2,-36,-91],
   [-2,-36,-92],
   [-90,4,89,91,92],
   [-90,34,89,91,92],
   [-4,-34,-89],
   [-4,-34,-91],
   [-4,-34,-92],
   [-91,6,89,90,92],
   [-91,32,89,90,92],
   [-6,-32,-89],
   [-6,-32,-90],
   [-6,-32,-92],
   [-92,8,89,90,91],
   [-92,30,89,90,91],
   [-8,-30,-89],
   [-8,-30,-90],
   [-8,-30,-91],
   [-93,1],
   [-93,37],
   [93,-1,-37],
   [-94,3],
   [-94,35],
   [94,-3,-35]]

private def chunk18 : List (List Int) :=
  [[-95,5],
   [-95,33],
   [95,-5,-33],
   [-96,7],
   [-96,31],
   [96,-7,-31],
   [-93,2,94,95,96],
   [-93,38,94,95,96],
   [-2,-38,-94],
   [-2,-38,-95],
   [-2,-38,-96],
   [-94,4,93,95,96],
   [-94,36,93,95,96],
   [-4,-36,-93],
   [-4,-36,-95],
   [-4,-36,-96],
   [-95,6,93,94,96],
   [-95,34,93,94,96],
   [-6,-34,-93],
   [-6,-34,-94],
   [-6,-34,-96],
   [-96,8,93,94,95],
   [-96,32,93,94,95],
   [-8,-32,-93]]

private def chunk19 : List (List Int) :=
  [[-8,-32,-94],
   [-8,-32,-95],
   [-97,3],
   [-97,37],
   [97,-3,-37],
   [-98,5],
   [-98,35],
   [98,-5,-35],
   [-99,7],
   [-99,33],
   [99,-7,-33],
   [-97,4,98,99],
   [-97,38,98,99],
   [-4,-38,-98],
   [-4,-38,-99],
   [-98,6,97,99],
   [-98,36,97,99],
   [-6,-36,-97],
   [-6,-36,-99],
   [-99,8,97,98],
   [-99,34,97,98],
   [-8,-34,-97],
   [-8,-34,-98],
   [-100,5]]

private def chunk20 : List (List Int) :=
  [[-100,37],
   [100,-5,-37],
   [-101,7],
   [-101,35],
   [101,-7,-35],
   [-100,6,101],
   [-100,38,101],
   [-6,-38,-101],
   [-101,8,100],
   [-101,36,100],
   [-8,-36,-100],
   [-102,7],
   [-102,37],
   [102,-7,-37],
   [-102,8],
   [-102,38]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-2] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,3] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-4] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,5] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-6] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-8] := hm 1 9 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40,41,42] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-9] := hm 1 14 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,11] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-11] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3,-9] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-45] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,4,44] := hm 2 2 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-44] := hm 2 4 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,13] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-13] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3,-11] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,5] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-5,-9] := hm 2 13 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-47] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-48] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,12,46,48] := hm 2 19 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-46] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-47] := hm 3 1 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-15] := hm 3 4 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-13] := hm 3 7 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5,-11] := hm 3 10 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-7,-9] := hm 3 13 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-50] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-51] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-52] := hm 3 18 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-52] := hm 3 23 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-52] := hm 4 4 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-49] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-50] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-51] := hm 4 9 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-17] := hm 4 12 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,15] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 4 16 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-7,-11] := hm 4 21 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,18,54,55,56] := hm 4 23 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-55] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-56] := hm 5 2 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,54,56] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,14,53,54,56] := hm 5 9 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,12,53,54,55] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-53] := hm 5 15 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-55] := hm 5 17 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-19] := hm 5 20 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,15] := hm 6 1 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,13] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-7,-13] := hm 6 5 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,20,58,59,60] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-58] := hm 6 8 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-60] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,4,57,59,60] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,18,57,59,60] := hm 6 12 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,14,57,58,59] := hm 6 22 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-57] := hm 6 23 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-58] := hm 7 0 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-21] := hm 7 4 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,5] := hm 7 8 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,15] := hm 7 12 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,22,62,63,64] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-62] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-63] := hm 7 17 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,61,63,64] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,20,61,63,64] := hm 7 20 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,62,64] := hm 8 0 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,61,62,64] := hm 8 1 _ rfl

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-23] := hm 8 12 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,5] := hm 8 16 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-7,-17] := hm 8 21 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-66] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-67] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-68] := hm 9 2 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-65] := hm 9 15 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-66] := hm 9 16 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-67] := hm 9 17 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-25] := hm 9 20 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,5] := hm 10 0 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-7,-19] := hm 10 5 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-70] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-71] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-72] := hm 10 10 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-69] := hm 10 23 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-70] := hm 11 0 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-71] := hm 11 1 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-1,-27] := hm 11 4 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,5] := hm 11 8 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-7,-21] := hm 11 13 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-74] := hm 11 16 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 11 17 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-76] := hm 11 18 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-73] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-74] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-75] := hm 12 9 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-1,-29] := hm 12 12 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,5] := hm 12 16 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-7,-23] := hm 12 21 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 13 0 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-79] := hm 13 1 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 13 2 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-77] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-78] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-79] := hm 13 17 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,31] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-1,-31] := hm 13 20 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,5] := hm 14 0 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-7,-25] := hm 14 5 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 14 8 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 14 9 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 14 10 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-81] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-82] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-83] := hm 15 1 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-1,-33] := hm 15 4 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,31] := hm 15 6 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,5] := hm 15 8 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-7,-27] := hm 15 13 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-86] := hm 15 16 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-87] := hm 15 17 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 15 18 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-85] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-86] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-87] := hm 16 9 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,35] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-1,-35] := hm 16 12 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,31] := hm 16 17 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-7,-29] := hm 16 21 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-90] := hm 17 0 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-91] := hm 17 1 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-92] := hm 17 2 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-89] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-90] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-91] := hm 17 17 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-1,-37] := hm 17 20 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-3,-35] := hm 17 23 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-5,-33] := hm 18 2 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-7,-31] := hm 18 5 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-94] := hm 18 8 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-95] := hm 18 9 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-96] := hm 18 10 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-93] := hm 18 13 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-93] := hm 18 18 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,3] := hm 19 2 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-3,-37] := hm 19 4 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,35] := hm 19 6 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-5,-35] := hm 19 7 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,33] := hm 19 9 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-7,-33] := hm 19 10 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,4,98,99] := hm 19 11 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-98] := hm 19 13 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-99] := hm 19 14 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,6,97,99] := hm 19 15 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-97] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-98] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,5] := hm 19 23 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-5,-37] := hm 20 1 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,35] := hm 20 3 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-7,-35] := hm 20 4 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,6,101] := hm 20 5 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-101] := hm 20 7 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-100] := hm 20 10 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-7,-37] := hm 20 13 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h7 hm _s0 v0

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h21 hm _s0 v0

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h25 hm v0 _s0

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h34 hm v0 _s0

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,41] := by
  intro v0 v1
  have _s0 : ¬p 38 := fun arg => h501 hm arg
  have _s1 : ¬p 41 := fun arg => h502 hm arg
  exact h36 hm _s0 v0 v1 _s1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h499 hm arg)
  exact h39 hm v0 _s0 _s1

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h44 hm v0 _s0 v1

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h499 hm arg)
  exact h47 hm v0 v1 _s0

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h50 hm _s0 v0 v1

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h499 hm arg)
  exact h62 hm v0 v1 _s0

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h65 hm _s0 v0 v1

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h66 hm _s0 v0 v1

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h73 hm v0 _s0 v1

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-47] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h74 hm v0 _s0 v1

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h499 hm arg)
  exact h86 hm v0 _s0 _s1

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h89 hm _s0 v0 v1

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h90 hm _s0 v0 v1

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 51 := Classical.byContradiction (fun arg => h516 hm arg)
  exact h91 hm _s0 v0 _s1

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 51 := Classical.byContradiction (fun arg => h516 hm arg)
  exact h96 hm v0 v1 _s0

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 51 := Classical.byContradiction (fun arg => h516 hm arg)
  exact h101 hm v0 v1 _s0

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h104 hm _s0 _s1 v0

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h522 hm arg
  exact h515 hm _s0 v0

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h105 hm _s0 _s1 v0

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h106 hm _s0 _s1 v0

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h523 hm arg
  exact h111 hm v0 _s0

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,18,55,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h527 hm arg
  exact h120 hm v0 v1 _s0 v2 v3

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h122 hm _s0 v0 v1

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h123 hm _s0 v0 v1

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h527 hm arg
  exact h129 hm v0 v1 v2 _s0 v3

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,14,53,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h527 hm arg
  exact h130 hm v0 v1 v2 _s0 v3

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,12,53,55] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h527 hm arg
  exact h135 hm v0 v1 v2 _s0 v3

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-53] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-55] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h141 hm v0 _s0 v1

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h523 hm arg
  exact h146 hm v0 _s0

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h150 hm v0 _s0 v1

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,20,58,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 58 := fun arg => h538 hm arg
  exact h152 hm v0 v1 v2 _s0 v3

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h153 hm _s0 v0 v1

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h155 hm _s0 v0 v1

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,4,57,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 58 := fun arg => h538 hm arg
  exact h156 hm v0 v1 v2 _s0 v3

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,18,57,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 58 := fun arg => h538 hm arg
  exact h157 hm v0 v1 v2 _s0 v3

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,14,57,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 58 := fun arg => h538 hm arg
  exact h167 hm v0 v1 v2 v3 _s0

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-57] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h168 hm _s0 v0 v1

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-58] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h169 hm _s0 v0 v1

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h173 hm v0 _s0 v1

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h523 hm arg
  exact h181 hm v0 _s0

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,22,62,63] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 63 := fun arg => h549 hm arg
  exact h184 hm v0 v1 v2 v3 _s0

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,61,63] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 63 := fun arg => h549 hm arg
  exact h188 hm v0 v1 v2 v3 _s0

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,20,61,63] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 63 := fun arg => h549 hm arg
  exact h189 hm v0 v1 v2 v3 _s0

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 63 := fun arg => h549 hm arg
  exact h193 hm v0 v1 v2 v3 _s0

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,61,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 63 := fun arg => h549 hm arg
  exact h194 hm v0 v1 v2 v3 _s0

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h205 hm v0 _s0 v1

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h214 hm v0 _s0 v1

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h217 hm _s0 v0 v1

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h218 hm _s0 v0 v1

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h219 hm _s0 v0 v1

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-65] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h232 hm _s0 v0 v1

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-66] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h233 hm _s0 v0 v1

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-67] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h234 hm _s0 v0 v1

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h237 hm v0 _s0 v1

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h246 hm v0 _s0 v1

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-69] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h264 hm _s0 v0 v1

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-70] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h265 hm _s0 v0 v1

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-71] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h266 hm _s0 v0 v1

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h269 hm v0 _s0 v1

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h278 hm v0 _s0 v1

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h281 hm _s0 v0 v1

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h282 hm _s0 v0 v1

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h283 hm _s0 v0 v1

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h296 hm _s0 v0 v1

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-74] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h297 hm _s0 v0 v1

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-75] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h298 hm _s0 v0 v1

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h301 hm v0 _s0 v1

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h310 hm v0 _s0 v1

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h313 hm _s0 v0 v1

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h314 hm _s0 v0 v1

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h315 hm _s0 v0 v1

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-77] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-78] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-79] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h333 hm v0 _s0 v1

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h342 hm v0 _s0 v1

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h345 hm _s0 v0 v1

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h346 hm _s0 v0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h347 hm _s0 v0 v1

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-81] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h360 hm _s0 v0 v1

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-82] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h361 hm _s0 v0 v1

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-83] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h362 hm _s0 v0 v1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h365 hm v0 _s0 v1

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h374 hm v0 _s0 v1

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h377 hm _s0 v0 v1

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h378 hm _s0 v0 v1

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h379 hm _s0 v0 v1

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-85] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h392 hm _s0 v0 v1

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-86] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h393 hm _s0 v0 v1

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-87] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h394 hm _s0 v0 v1

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  exact h397 hm v0 _s0 v1

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-29] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h406 hm v0 _s0 v1

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h409 hm _s0 v0 v1

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h410 hm _s0 v0 v1

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h411 hm _s0 v0 v1

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-89] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-90] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-91] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h497 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h500 hm arg)
  exact h429 hm v0 _s0 _s1

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-31] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h438 hm v0 _s0 v1

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h441 hm _s0 _s1 v0

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h442 hm _s0 _s1 v0

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h443 hm _s0 _s1 v0

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 95 := fun arg => h617 hm arg
  exact h614 hm _s0 v0

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h618 hm arg
  exact h18 hm v0 _s0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h618 hm arg
  exact h332 hm v0 _s0

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h618 hm arg
  exact h367 hm v0 _s0

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h618 hm arg
  exact h402 hm v0 _s0

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h613 hm arg)
  exact h446 hm v0 v1 _s0

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h613 hm arg)
  exact h451 hm v0 v1 _s0

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-3] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h500 hm arg)
  exact h461 hm v0 v1 _s0

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-33] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h467 hm v0 _s0 v1

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-98] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h470 hm v0 _s0 v1

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-99] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h471 hm v0 _s0 v1

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-97] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-98] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-5] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h500 hm arg)
  exact h482 hm v0 v1 _s0

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-35] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h485 hm v0 _s0 v1

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-101] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h488 hm v0 _s0 v1

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h498 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h500 hm arg)
  exact h494 hm v0 _s0 _s1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 93 := fun arg => h615 hm arg
  have _s1 : ¬p 94 := fun arg => h616 hm arg
  have _s2 : p 34 := Classical.byContradiction (fun arg => h484 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h633 hm arg v0
  have _s4 : ¬p 2 := fun arg => h432 hm _s0 arg _s2
  have _s5 : ¬p 39 := fun arg => h27 hm arg _s4
  have _s6 : ¬p 96 := fun arg => h459 hm arg _s4
  have _s7 : p 40 := Classical.byContradiction (fun arg => h503 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h30 hm _s7 arg)
  have _s9 : ¬p 32 := fun arg => h435 hm _s1 _s8 arg
  have _s10 : p 97 := Classical.byContradiction (fun arg => h464 hm arg _s8 _s2)
  have _s11 : ¬p 98 := fun arg => h466 hm arg _s9
  exact h472 hm _s10 _s3 _s6 _s11

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 100 := fun arg => h636 hm arg
  exact h632 hm _s0 v0

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h637 hm arg
  exact h20 hm v0 _s0

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h637 hm arg
  exact h396 hm v0 _s0

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h637 hm arg
  exact h463 hm v0 _s0

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 100 := fun arg => h636 hm arg
  have _s1 : ¬p 50 := fun arg => h525 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h480 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h486 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h83 hm _s1 _s2 arg
  have _s5 : ¬p 40 := fun arg => h31 hm arg _s3
  have _s6 : ¬p 43 := fun arg => h43 hm arg _s4
  have _s7 : p 39 := Classical.byContradiction (fun arg => h503 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h27 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h28 hm _s7 arg
  have _s10 : p 44 := Classical.byContradiction (fun arg => h506 hm arg _s8)
  exact h51 hm _s10 _s9 _s6

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 99 := fun arg => h641 hm arg
  exact h631 hm _s0 v0

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h3 hm v0 _s0

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h30 hm v0 _s0

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h60 hm v0 _s0

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h113 hm v0 _s0

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h177 hm v0 _s0

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h209 hm v0 _s0

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h241 hm v0 _s0

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h273 hm v0 _s0

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h305 hm v0 _s0

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h337 hm v0 _s0

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h642 hm arg
  exact h369 hm v0 _s0

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h644 hm arg
  exact h503 hm v0 _s0

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h654 hm arg)
  exact h27 hm _s0 v0

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h654 hm arg)
  exact h28 hm _s0 v0

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h655 hm arg)
  exact h506 hm v0 _s0

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h655 hm arg)
  have _s1 : ¬p 49 := fun arg => h524 hm arg
  exact h80 hm _s1 _s0 v0

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h655 hm arg)
  exact h625 hm v0 _s0

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h657 hm arg)
  exact h507 hm v0 _s0

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h657 hm arg)
  have _s1 : ¬p 3 := fun arg => h656 hm arg
  exact h51 hm _s0 _s1 v0

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h658 hm arg
  exact h9 hm v0 _s0

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h658 hm arg
  exact h55 hm v0 _s0

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h658 hm arg
  exact h149 hm v0 _s0

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 96 := Classical.byContradiction (fun arg => h659 hm arg)
  exact h629 hm v0 _s0

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99] := by
  intro v0
  have _s0 : p 96 := Classical.byContradiction (fun arg => h659 hm arg)
  have _s1 : ¬p 97 := fun arg => h640 hm arg
  have _s2 : ¬p 3 := fun arg => h656 hm arg
  exact h468 hm _s0 _s2 _s1 v0

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h660 hm arg
  have _s1 : ¬p 45 := fun arg => h663 hm arg
  have _s2 : ¬p 47 := fun arg => h645 hm arg
  exact h68 hm v0 _s0 _s1 _s2

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h661 hm arg)
  exact h43 hm _s0 v0

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 98 := Classical.byContradiction (fun arg => h666 hm arg)
  exact h466 hm _s0 v0

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 46 := fun arg => h667 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h668 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h655 hm arg)
  exact h59 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h670 hm)

theorem decoded : (numeric data).relabel (decode 3 14) = specification 3 14 [] := by rfl

theorem covered : (specification 3 14 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 14) unsat

#print axioms covered

end Green28R06.Pair03x14

