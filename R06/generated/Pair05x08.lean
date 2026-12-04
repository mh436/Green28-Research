import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x08

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [2],
   [12],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [-22,21],
   [-24,23],
   [-26,25],
   [-28,27],
   [-30,29],
   [14],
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
   [31,32,33,34,35,36],
   [-37,1],
   [-37,13],
   [37,-1,-13],
   [-37,2],
   [-37,14],
   [-38,1],
   [-38,15],
   [38,-1,-15],
   [-39,3],
   [-39,13]]

private def chunk2 : List (List Int) :=
  [[39,-3,-13],
   [-38,2,39],
   [-38,16,39],
   [-2,-16,-39],
   [-39,4,38],
   [-39,14,38],
   [-4,-14,-38],
   [-40,1],
   [-40,17],
   [40,-1,-17],
   [-41,3],
   [-41,15],
   [41,-3,-15],
   [-42,5],
   [-42,13],
   [42,-5,-13],
   [-40,2,41,42],
   [-40,18,41,42],
   [-2,-18,-41],
   [-2,-18,-42],
   [-41,4,40,42],
   [-41,16,40,42],
   [-4,-16,-40],
   [-4,-16,-42]]

private def chunk3 : List (List Int) :=
  [[-42,6,40,41],
   [-42,14,40,41],
   [-6,-14,-40],
   [-6,-14,-41],
   [-43,1],
   [-43,19],
   [43,-1,-19],
   [-44,3],
   [-44,17],
   [44,-3,-17],
   [-45,5],
   [-45,15],
   [45,-5,-15],
   [-46,7],
   [-46,13],
   [46,-7,-13],
   [-43,2,44,45,46],
   [-43,20,44,45,46],
   [-2,-20,-44],
   [-2,-20,-45],
   [-2,-20,-46],
   [-44,4,43,45,46],
   [-44,18,43,45,46],
   [-4,-18,-43]]

private def chunk4 : List (List Int) :=
  [[-4,-18,-45],
   [-4,-18,-46],
   [-45,6,43,44,46],
   [-45,16,43,44,46],
   [-6,-16,-43],
   [-6,-16,-44],
   [-6,-16,-46],
   [-46,8,43,44,45],
   [-46,14,43,44,45],
   [-8,-14,-43],
   [-8,-14,-44],
   [-8,-14,-45],
   [-47,1],
   [-47,21],
   [47,-1,-21],
   [-48,3],
   [-48,19],
   [48,-3,-19],
   [-49,5],
   [-49,17],
   [49,-5,-17],
   [-50,7],
   [-50,15],
   [50,-7,-15]]

private def chunk5 : List (List Int) :=
  [[-51,9],
   [-51,13],
   [51,-9,-13],
   [-47,2,48,49,50,51],
   [-47,22,48,49,50,51],
   [-2,-22,-48],
   [-2,-22,-49],
   [-2,-22,-50],
   [-2,-22,-51],
   [-48,4,47,49,50,51],
   [-48,20,47,49,50,51],
   [-4,-20,-47],
   [-4,-20,-49],
   [-4,-20,-50],
   [-4,-20,-51],
   [-49,6,47,48,50,51],
   [-49,18,47,48,50,51],
   [-6,-18,-47],
   [-6,-18,-48],
   [-6,-18,-50],
   [-6,-18,-51],
   [-50,8,47,48,49,51],
   [-50,16,47,48,49,51],
   [-8,-16,-47]]

private def chunk6 : List (List Int) :=
  [[-8,-16,-48],
   [-8,-16,-49],
   [-8,-16,-51],
   [-51,10,47,48,49,50],
   [-51,14,47,48,49,50],
   [-10,-14,-47],
   [-10,-14,-48],
   [-10,-14,-49],
   [-10,-14,-50],
   [-52,1],
   [-52,23],
   [52,-1,-23],
   [-53,3],
   [-53,21],
   [53,-3,-21],
   [-54,5],
   [-54,19],
   [54,-5,-19],
   [-55,7],
   [-55,17],
   [55,-7,-17],
   [-56,9],
   [-56,15],
   [56,-9,-15]]

private def chunk7 : List (List Int) :=
  [[-57,11],
   [-57,13],
   [57,-11,-13],
   [-52,2,53,54,55,56,57],
   [-52,24,53,54,55,56,57],
   [-2,-24,-53],
   [-2,-24,-54],
   [-2,-24,-55],
   [-2,-24,-56],
   [-2,-24,-57],
   [-53,4,52,54,55,56,57],
   [-53,22,52,54,55,56,57],
   [-4,-22,-52],
   [-4,-22,-54],
   [-4,-22,-55],
   [-4,-22,-56],
   [-4,-22,-57],
   [-54,6,52,53,55,56,57],
   [-54,20,52,53,55,56,57],
   [-6,-20,-52],
   [-6,-20,-53],
   [-6,-20,-55],
   [-6,-20,-56],
   [-6,-20,-57]]

private def chunk8 : List (List Int) :=
  [[-55,8,52,53,54,56,57],
   [-55,18,52,53,54,56,57],
   [-8,-18,-52],
   [-8,-18,-53],
   [-8,-18,-54],
   [-8,-18,-56],
   [-8,-18,-57],
   [-56,10,52,53,54,55,57],
   [-56,16,52,53,54,55,57],
   [-10,-16,-52],
   [-10,-16,-53],
   [-10,-16,-54],
   [-10,-16,-55],
   [-10,-16,-57],
   [-57,12,52,53,54,55,56],
   [-57,14,52,53,54,55,56],
   [-12,-14,-52],
   [-12,-14,-53],
   [-12,-14,-54],
   [-12,-14,-55],
   [-12,-14,-56],
   [-58,1],
   [-58,25],
   [58,-1,-25]]

private def chunk9 : List (List Int) :=
  [[-59,3],
   [-59,23],
   [59,-3,-23],
   [-60,5],
   [-60,21],
   [60,-5,-21],
   [-61,7],
   [-61,19],
   [61,-7,-19],
   [-62,9],
   [-62,17],
   [62,-9,-17],
   [-63,11],
   [-63,15],
   [63,-11,-15],
   [-58,2,59,60,61,62,63],
   [-58,26,59,60,61,62,63],
   [-2,-26,-59],
   [-2,-26,-60],
   [-2,-26,-61],
   [-2,-26,-62],
   [-2,-26,-63],
   [-59,4,58,60,61,62,63],
   [-59,24,58,60,61,62,63]]

private def chunk10 : List (List Int) :=
  [[-4,-24,-58],
   [-4,-24,-60],
   [-4,-24,-61],
   [-4,-24,-62],
   [-4,-24,-63],
   [-60,6,58,59,61,62,63],
   [-60,22,58,59,61,62,63],
   [-6,-22,-58],
   [-6,-22,-59],
   [-6,-22,-61],
   [-6,-22,-62],
   [-6,-22,-63],
   [-61,8,58,59,60,62,63],
   [-61,20,58,59,60,62,63],
   [-8,-20,-58],
   [-8,-20,-59],
   [-8,-20,-60],
   [-8,-20,-62],
   [-8,-20,-63],
   [-62,10,58,59,60,61,63],
   [-62,18,58,59,60,61,63],
   [-10,-18,-58],
   [-10,-18,-59],
   [-10,-18,-60]]

private def chunk11 : List (List Int) :=
  [[-10,-18,-61],
   [-10,-18,-63],
   [-63,12,58,59,60,61,62],
   [-63,16,58,59,60,61,62],
   [-12,-16,-58],
   [-12,-16,-59],
   [-12,-16,-60],
   [-12,-16,-61],
   [-12,-16,-62],
   [-64,1],
   [-64,27],
   [64,-1,-27],
   [-65,3],
   [-65,25],
   [65,-3,-25],
   [-66,5],
   [-66,23],
   [66,-5,-23],
   [-67,7],
   [-67,21],
   [67,-7,-21],
   [-68,9],
   [-68,19],
   [68,-9,-19]]

private def chunk12 : List (List Int) :=
  [[-69,11],
   [-69,17],
   [69,-11,-17],
   [-64,2,65,66,67,68,69],
   [-64,28,65,66,67,68,69],
   [-2,-28,-65],
   [-2,-28,-66],
   [-2,-28,-67],
   [-2,-28,-68],
   [-2,-28,-69],
   [-65,4,64,66,67,68,69],
   [-65,26,64,66,67,68,69],
   [-4,-26,-64],
   [-4,-26,-66],
   [-4,-26,-67],
   [-4,-26,-68],
   [-4,-26,-69],
   [-66,6,64,65,67,68,69],
   [-66,24,64,65,67,68,69],
   [-6,-24,-64],
   [-6,-24,-65],
   [-6,-24,-67],
   [-6,-24,-68],
   [-6,-24,-69]]

private def chunk13 : List (List Int) :=
  [[-67,8,64,65,66,68,69],
   [-67,22,64,65,66,68,69],
   [-8,-22,-64],
   [-8,-22,-65],
   [-8,-22,-66],
   [-8,-22,-68],
   [-8,-22,-69],
   [-68,10,64,65,66,67,69],
   [-68,20,64,65,66,67,69],
   [-10,-20,-64],
   [-10,-20,-65],
   [-10,-20,-66],
   [-10,-20,-67],
   [-10,-20,-69],
   [-69,12,64,65,66,67,68],
   [-69,18,64,65,66,67,68],
   [-12,-18,-64],
   [-12,-18,-65],
   [-12,-18,-66],
   [-12,-18,-67],
   [-12,-18,-68],
   [-70,1],
   [-70,29],
   [70,-1,-29]]

private def chunk14 : List (List Int) :=
  [[-71,3],
   [-71,27],
   [71,-3,-27],
   [-72,5],
   [-72,25],
   [72,-5,-25],
   [-73,7],
   [-73,23],
   [73,-7,-23],
   [-74,9],
   [-74,21],
   [74,-9,-21],
   [-75,11],
   [-75,19],
   [75,-11,-19],
   [-70,2,71,72,73,74,75],
   [-70,30,71,72,73,74,75],
   [-2,-30,-71],
   [-2,-30,-72],
   [-2,-30,-73],
   [-2,-30,-74],
   [-2,-30,-75],
   [-71,4,70,72,73,74,75],
   [-71,28,70,72,73,74,75]]

private def chunk15 : List (List Int) :=
  [[-4,-28,-70],
   [-4,-28,-72],
   [-4,-28,-73],
   [-4,-28,-74],
   [-4,-28,-75],
   [-72,6,70,71,73,74,75],
   [-72,26,70,71,73,74,75],
   [-6,-26,-70],
   [-6,-26,-71],
   [-6,-26,-73],
   [-6,-26,-74],
   [-6,-26,-75],
   [-73,8,70,71,72,74,75],
   [-73,24,70,71,72,74,75],
   [-8,-24,-70],
   [-8,-24,-71],
   [-8,-24,-72],
   [-8,-24,-74],
   [-8,-24,-75],
   [-74,10,70,71,72,73,75],
   [-74,22,70,71,72,73,75],
   [-10,-22,-70],
   [-10,-22,-71],
   [-10,-22,-72]]

private def chunk16 : List (List Int) :=
  [[-10,-22,-73],
   [-10,-22,-75],
   [-75,12,70,71,72,73,74],
   [-75,20,70,71,72,73,74],
   [-12,-20,-70],
   [-12,-20,-71],
   [-12,-20,-72],
   [-12,-20,-73],
   [-12,-20,-74],
   [-76,3],
   [-76,29],
   [76,-3,-29],
   [-77,5],
   [-77,27],
   [77,-5,-27],
   [-78,7],
   [-78,25],
   [78,-7,-25],
   [-79,9],
   [-79,23],
   [79,-9,-23],
   [-80,11],
   [-80,21],
   [80,-11,-21]]

private def chunk17 : List (List Int) :=
  [[-76,4,77,78,79,80],
   [-76,30,77,78,79,80],
   [-4,-30,-77],
   [-4,-30,-78],
   [-4,-30,-79],
   [-4,-30,-80],
   [-77,6,76,78,79,80],
   [-77,28,76,78,79,80],
   [-6,-28,-76],
   [-6,-28,-78],
   [-6,-28,-79],
   [-6,-28,-80],
   [-78,8,76,77,79,80],
   [-78,26,76,77,79,80],
   [-8,-26,-76],
   [-8,-26,-77],
   [-8,-26,-79],
   [-8,-26,-80],
   [-79,10,76,77,78,80],
   [-79,24,76,77,78,80],
   [-10,-24,-76],
   [-10,-24,-77],
   [-10,-24,-78],
   [-10,-24,-80]]

private def chunk18 : List (List Int) :=
  [[-80,12,76,77,78,79],
   [-80,22,76,77,78,79],
   [-12,-22,-76],
   [-12,-22,-77],
   [-12,-22,-78],
   [-12,-22,-79],
   [-81,5],
   [-81,29],
   [81,-5,-29],
   [-82,7],
   [-82,27],
   [82,-7,-27],
   [-83,9],
   [-83,25],
   [83,-9,-25],
   [-84,11],
   [-84,23],
   [84,-11,-23],
   [-81,6,82,83,84],
   [-81,30,82,83,84],
   [-6,-30,-82],
   [-6,-30,-83],
   [-6,-30,-84],
   [-82,8,81,83,84]]

private def chunk19 : List (List Int) :=
  [[-82,28,81,83,84],
   [-8,-28,-81],
   [-8,-28,-83],
   [-8,-28,-84],
   [-83,10,81,82,84],
   [-83,26,81,82,84],
   [-10,-26,-81],
   [-10,-26,-82],
   [-10,-26,-84],
   [-84,12,81,82,83],
   [-84,24,81,82,83],
   [-12,-24,-81],
   [-12,-24,-82],
   [-12,-24,-83],
   [-85,7],
   [-85,29],
   [85,-7,-29],
   [-86,9],
   [-86,27],
   [86,-9,-27],
   [-87,11],
   [-87,25],
   [87,-11,-25],
   [-85,8,86,87]]

private def chunk20 : List (List Int) :=
  [[-85,30,86,87],
   [-8,-30,-86],
   [-8,-30,-87],
   [-86,10,85,87],
   [-86,28,85,87],
   [-10,-28,-85],
   [-10,-28,-87],
   [-87,12,85,86],
   [-87,26,85,86],
   [-12,-26,-85],
   [-12,-26,-86],
   [-88,9],
   [-88,29],
   [88,-9,-29],
   [-89,11],
   [-89,27],
   [89,-11,-27],
   [-88,10,89],
   [-88,30,89],
   [-10,-30,-89],
   [-89,12,88],
   [-89,28,88],
   [-12,-28,-88],
   [-90,11]]

private def chunk21 : List (List Int) :=
  [[-90,29],
   [90,-11,-29],
   [-90,12],
   [-90,30]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-2] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,3] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-4] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,5] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-6] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,7] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-8] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,9] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-10] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-12] := hm 1 11 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,32,33,34,35,36] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-13] := hm 1 16 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-15] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-3,-13] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-39] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-38] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,17] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-17] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,3] := hm 2 10 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-5,-13] := hm 2 15 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-41] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-42] := hm 2 19 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,6,40,41] := hm 3 0 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-40] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-41] := hm 3 3 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,19] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-19] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,17] := hm 3 8 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,5] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,15] := hm 3 11 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-7,-13] := hm 3 15 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-44] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-45] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-46] := hm 3 20 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,8,43,44,45] := hm 4 7 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-43] := hm 4 9 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-44] := hm 4 10 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-45] := hm 4 11 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,21] := hm 4 13 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-21] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,19] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,5] := hm 4 18 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,15] := hm 4 22 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-9,-13] := hm 5 2 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-48] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-49] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-50] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-51] := hm 5 8 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,10,47,48,49,50] := hm 6 3 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-47] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-48] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-49] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-50] := hm 6 8 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-23] := hm 6 11 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-21] := hm 6 14 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7,-17] := hm 6 20 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-9,-15] := hm 6 23 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-11,-13] := hm 7 2 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 7 9 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-57] := hm 7 16 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-57] := hm 7 23 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-57] := hm 8 6 _ rfl

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-57] := hm 8 13 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-52] := hm 8 16 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-53] := hm 8 17 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-54] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-55] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-56] := hm 8 20 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-25] := hm 8 23 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,23] := hm 9 1 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,19] := hm 9 7 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-11,-15] := hm 9 14 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,26,59,60,61,62,63] := hm 9 16 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-63] := hm 9 21 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,6,58,59,61,62,63] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,22,58,59,61,62,63] := hm 10 6 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,8,58,59,60,62,63] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,20,58,59,60,62,63] := hm 10 13 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,10,58,59,60,61,63] := hm 10 19 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,18,58,59,60,61,63] := hm 10 20 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,16,58,59,60,61,62] := hm 11 3 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-58] := hm 11 4 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-60] := hm 11 6 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-61] := hm 11 7 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-62] := hm 11 8 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,27] := hm 11 10 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-1,-27] := hm 11 11 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,23] := hm 11 16 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,19] := hm 11 22 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-11,-17] := hm 12 2 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,28,65,66,67,68,69] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 12 5 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-68] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,4,64,66,67,68,69] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,26,64,66,67,68,69] := hm 12 11 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,8,64,65,66,68,69] := hm 13 0 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,64,65,66,68,69] := hm 13 1 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,10,64,65,66,67,69] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,20,64,65,66,67,69] := hm 13 8 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,64,65,66,67,68] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-64] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-65] := hm 13 17 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-67] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-68] := hm 13 20 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-1,-29] := hm 13 23 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-3,-27] := hm 14 2 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-5,-25] := hm 14 5 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,23] := hm 14 7 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-9,-21] := hm 14 11 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-11,-19] := hm 14 14 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-71] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 14 18 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 14 20 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-75] := hm 14 21 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-70] := hm 15 0 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-70] := hm 15 7 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-70] := hm 15 21 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,3] := hm 16 9 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-3,-29] := hm 16 11 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,27] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-5,-27] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,7] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,25] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-7,-25] := hm 16 17 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,23] := hm 16 19 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,21] := hm 16 22 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-11,-21] := hm 16 23 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,4,77,78,79,80] := hm 17 0 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-77] := hm 17 2 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-78] := hm 17 3 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-80] := hm 17 5 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,6,76,78,79,80] := hm 17 6 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,28,76,78,79,80] := hm 17 7 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,8,76,77,79,80] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,76,77,79,80] := hm 17 13 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,22,76,77,78,79] := hm 18 1 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-76] := hm 18 2 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-77] := hm 18 3 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-78] := hm 18 4 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-5,-29] := hm 18 8 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,27] := hm 18 10 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-7,-27] := hm 18 11 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,25] := hm 18 13 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,23] := hm 18 16 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,6,82,83,84] := hm 18 18 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-82] := hm 18 20 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-83] := hm 18 21 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,8,81,83,84] := hm 18 23 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,28,81,83,84] := hm 19 0 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,10,81,82,84] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,26,81,82,84] := hm 19 5 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-7,-29] := hm 19 16 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,27] := hm 19 18 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-9,-27] := hm 19 19 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,25] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-11,-25] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,8,86,87] := hm 19 23 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-86] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-87] := hm 20 2 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-85] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-86] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,9] := hm 20 11 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-9,-29] := hm 20 13 _ rfl

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,27] := hm 20 15 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-11,-27] := hm 20 16 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,10,89] := hm 20 17 _ rfl

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-89] := hm 20 19 _ rfl

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,28,88] := hm 20 21 _ rfl

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-88] := hm 20 22 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-11,-29] := hm 21 1 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h9 hm _s0 v0

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h17 hm _s0 v0

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h21 hm v0 _s0

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h36 hm v0 _s0

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,33,34,35] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 30 := fun arg => h513 hm arg
  have _s1 : ¬p 35 := fun arg => h514 hm arg
  exact h38 hm _s0 v0 v1 v2 v3 _s1

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h511 hm arg)
  exact h41 hm v0 _s0 _s1

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h46 hm v0 _s0 v1

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h511 hm arg)
  exact h49 hm v0 v1 _s0

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h52 hm _s0 v0 v1

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h58 hm v0 _s0 v1

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h511 hm arg)
  exact h64 hm v0 v1 _s0

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h67 hm _s0 v0 v1

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h68 hm _s0 v0 v1

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h75 hm v0 _s0 v1

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-41] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h511 hm arg)
  exact h88 hm v0 v1 _s0

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h91 hm _s0 v0 v1

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h92 hm _s0 v0 v1

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-43] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h106 hm v0 _s0 v1

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h107 hm v0 _s0 v1

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-45] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h511 hm arg)
  exact h123 hm v0 v1 _s0

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-47] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h150 hm v0 _s0 v1

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-48] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h151 hm v0 _s0 v1

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-49] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h152 hm v0 _s0 v1

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-50] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h153 hm v0 _s0 v1

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h510 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h511 hm arg)
  exact h171 hm v0 _s0 _s1

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h174 hm _s0 v0 v1

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h175 hm _s0 v0 v1

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h176 hm _s0 v0 v1

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 56 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h178 hm _s0 v0 _s1

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 56 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h185 hm v0 v1 _s0

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 56 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h192 hm v0 v1 _s0

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 56 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h199 hm v0 v1 _s0

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 56 := Classical.byContradiction (fun arg => h546 hm arg)
  exact h206 hm v0 v1 _s0

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h209 hm _s0 _s1 v0

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 51 := fun arg => h556 hm arg
  exact h545 hm _s0 v0

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h210 hm _s0 _s1 v0

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h211 hm _s0 _s1 v0

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h212 hm _s0 _s1 v0

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h213 hm _s0 _s1 v0

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h557 hm arg
  exact h218 hm v0 _s0

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h510 hm arg)
  exact h231 hm v0 _s0 v1

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,26,60,61,62,63] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 58 := fun arg => h563 hm arg
  exact h233 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h235 hm _s0 v0 v1

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h236 hm _s0 v0 v1

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h237 hm _s0 v0 v1

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h238 hm _s0 v0 v1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,6,58,61,62,63] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 58 := fun arg => h563 hm arg
  exact h246 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,22,58,61,62,63] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 58 := fun arg => h563 hm arg
  exact h247 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,8,58,60,62,63] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 58 := fun arg => h563 hm arg
  exact h253 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,20,58,60,62,63] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 58 := fun arg => h563 hm arg
  exact h254 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,10,58,60,61,63] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 58 := fun arg => h563 hm arg
  exact h260 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,18,58,60,61,63] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 58 := fun arg => h563 hm arg
  exact h261 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,16,58,60,61,62] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 58 := fun arg => h563 hm arg
  exact h268 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-58] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h269 hm _s0 v0 v1

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-60] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h271 hm _s0 v0 v1

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-61] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h272 hm _s0 v0 v1

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-62] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h273 hm _s0 v0 v1

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h276 hm v0 _s0 v1

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h557 hm arg
  exact h281 hm v0 _s0

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h510 hm arg)
  exact h291 hm v0 _s0 v1

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,28,65,67,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h293 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h294 hm _s0 v0 v1

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h296 hm _s0 v0 v1

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h297 hm _s0 v0 v1

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h298 hm _s0 v0 v1

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,4,64,67,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h299 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,26,64,67,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h300 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,8,64,65,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h313 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,64,65,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h314 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,10,64,65,67,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h320 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,20,64,65,67,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h321 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,64,65,67,68] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 65 := fun arg => h582 hm arg
  exact h328 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-64] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-65] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-67] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-68] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h509 hm arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h512 hm arg)
  exact h336 hm v0 _s0 _s1

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h557 hm arg
  exact h344 hm v0 _s0

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h510 hm arg)
  exact h351 hm v0 _s0 v1

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h354 hm _s0 _s1 v0

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h355 hm _s0 _s1 v0

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h357 hm _s0 _s1 v0

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h358 hm _s0 _s1 v0

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 74 := fun arg => h606 hm arg
  exact h602 hm _s0 v0

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h607 hm arg
  exact h12 hm v0 _s0

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h607 hm arg
  exact h78 hm v0 _s0

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h607 hm arg
  exact h113 hm v0 _s0

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h607 hm arg
  exact h224 hm v0 _s0

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h607 hm arg
  exact h287 hm v0 _s0

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28] := by
  intro v0 v1
  have _s0 : p 69 := Classical.byContradiction (fun arg => h600 hm arg)
  exact h361 hm v0 v1 _s0

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26] := by
  intro v0 v1
  have _s0 : p 69 := Classical.byContradiction (fun arg => h600 hm arg)
  exact h368 hm v0 v1 _s0

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22] := by
  intro v0 v1
  have _s0 : p 69 := Classical.byContradiction (fun arg => h600 hm arg)
  exact h382 hm v0 v1 _s0

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-3] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h512 hm arg)
  exact h396 hm v0 v1 _s0

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h557 hm arg
  exact h404 hm v0 _s0

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h510 hm arg)
  exact h408 hm v0 _s0 v1

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,4,77,78,80] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 78 := fun arg => h617 hm arg
  exact h409 hm v0 v1 v2 v3 _s0 v4

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-77] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h411 hm v0 _s0 v1

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-78] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h412 hm v0 _s0 v1

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-80] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h414 hm v0 _s0 v1

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,6,76,78,80] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 78 := fun arg => h617 hm arg
  exact h415 hm v0 v1 v2 v3 _s0 v4

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,28,76,78,80] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 78 := fun arg => h617 hm arg
  exact h416 hm v0 v1 v2 v3 _s0 v4

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,8,76,77,80] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 78 := fun arg => h617 hm arg
  exact h421 hm v0 v1 v2 v3 _s0 v4

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,76,77,80] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 78 := fun arg => h617 hm arg
  exact h422 hm v0 v1 v2 v3 _s0 v4

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,22,76,77,78] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 78 := fun arg => h617 hm arg
  exact h434 hm v0 v1 v2 v3 v4 _s0

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-76] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h435 hm _s0 v0 v1

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-77] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h436 hm _s0 v0 v1

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-78] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h437 hm _s0 v0 v1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-5] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h512 hm arg)
  exact h441 hm v0 v1 _s0

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h557 hm arg
  exact h449 hm v0 _s0

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,6,82,83] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 83 := fun arg => h632 hm arg
  exact h451 hm v0 v1 v2 v3 _s0

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-82] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h453 hm v0 _s0 v1

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-83] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h454 hm v0 _s0 v1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,8,81,83] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 83 := fun arg => h632 hm arg
  exact h456 hm v0 v1 v2 v3 _s0

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,28,81,83] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 83 := fun arg => h632 hm arg
  exact h457 hm v0 v1 v2 v3 _s0

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,10,81,82] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 83 := fun arg => h632 hm arg
  exact h461 hm v0 v1 v2 v3 _s0

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,26,81,82] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 83 := fun arg => h632 hm arg
  exact h462 hm v0 v1 v2 v3 _s0

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-7] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h512 hm arg)
  exact h473 hm v0 v1 _s0

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h510 hm arg)
  exact h479 hm v0 _s0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-86] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h482 hm v0 _s0 v1

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-87] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h483 hm v0 _s0 v1

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-85] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-86] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-9] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h512 hm arg)
  exact h494 hm v0 v1 _s0

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h510 hm arg)
  exact h497 hm v0 _s0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-89] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h500 hm v0 _s0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-88] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h503 hm _s0 v0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h510 hm arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h512 hm arg)
  exact h506 hm v0 _s0 _s1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,-89] := by
  intro v0 v1
  have _s0 : ¬p 70 := fun arg => h603 hm arg
  have _s1 : ¬p 55 := fun arg => h561 hm arg
  have _s2 : ¬p 73 := fun arg => h605 hm arg
  have _s3 : ¬p 42 := fun arg => h609 hm arg
  have _s4 : ¬p 47 := fun arg => h610 hm arg
  have _s5 : p 26 := Classical.byContradiction (fun arg => h496 hm v1 arg)
  have _s6 : ¬p 2 := fun arg => h339 hm _s0 arg _s5
  have _s7 : ¬p 75 := fun arg => h394 hm arg _s6
  have _s8 : ¬p 43 := fun arg => h80 hm arg _s6
  have _s9 : ¬p 9 := fun arg => h648 hm arg v1
  have _s10 : p 8 := Classical.byContradiction (fun arg => h492 hm v0 arg)
  have _s11 : ¬p 27 := fun arg => h649 hm arg v0
  have _s12 : p 50 := Classical.byContradiction (fun arg => h536 hm arg _s10)
  have _s13 : ¬p 14 := fun arg => h168 hm _s1 _s10 arg
  have _s14 : ¬p 20 := fun arg => h348 hm _s2 _s10 arg
  have _s15 : p 85 := Classical.byContradiction (fun arg => h476 hm arg _s10 _s5)
  have _s16 : ¬p 44 := fun arg => h84 hm arg _s13
  have _s17 : ¬p 49 := fun arg => h119 hm arg _s13
  have _s18 : ¬p 46 := fun arg => h110 hm arg _s14
  have _s19 : ¬p 79 := fun arg => h407 hm arg _s14
  have _s20 : ¬p 7 := fun arg => h642 hm arg _s15
  have _s21 : ¬p 45 := fun arg => h104 hm arg _s20 _s3 _s8 _s16
  have _s22 : p 48 := Classical.byContradiction (fun arg => h148 hm _s12 _s9 _s18 _s4 arg _s17)
  have _s23 : ¬p 6 := fun arg => h528 hm _s21 arg
  have _s24 : p 4 := Classical.byContradiction (fun arg => h115 hm _s22 arg)
  have _s25 : ¬p 77 := fun arg => h400 hm arg _s23
  have _s26 : p 76 := Classical.byContradiction (fun arg => h399 hm arg _s24 _s5)
  exact h624 hm _s26 _s11 _s7 _s25 _s19

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-89] := by
  intro v0 v1
  have _s0 : ¬p 70 := fun arg => h603 hm arg
  have _s1 : ¬p 87 := fun arg => h651 hm arg v1
  have _s2 : ¬p 8 := fun arg => h646 hm _s1 arg
  have _s3 : ¬p 34 := fun arg => h32 hm arg _s2
  have _s4 : p 26 := Classical.byContradiction (fun arg => h496 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h339 hm _s0 arg _s4
  have _s6 : ¬p 31 := fun arg => h23 hm arg _s5
  have _s7 : ¬p 32 := fun arg => h27 hm arg v0
  have _s8 : ¬p 81 := fun arg => h634 hm v0 arg
  have _s9 : p 33 := Classical.byContradiction (fun arg => h515 hm _s6 _s7 arg _s3)
  have _s10 : ¬p 6 := fun arg => h444 hm _s8 arg _s4
  exact h29 hm _s9 _s10

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 70 := fun arg => h603 hm arg
  have _s1 : ¬p 42 := fun arg => h609 hm arg
  have _s2 : p 26 := Classical.byContradiction (fun arg => h496 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h339 hm _s0 arg _s2
  have _s4 : ¬p 31 := fun arg => h23 hm arg _s3
  have _s5 : ¬p 40 := fun arg => h59 hm arg _s3
  have _s6 : ¬p 43 := fun arg => h80 hm arg _s3
  have _s7 : ¬p 87 := fun arg => h651 hm arg v0
  have _s8 : ¬p 8 := fun arg => h646 hm _s7 arg
  have _s9 : p 27 := Classical.byContradiction (fun arg => h502 hm v0 arg _s7)
  have _s10 : ¬p 34 := fun arg => h32 hm arg _s8
  have _s11 : ¬p 68 := fun arg => h588 hm _s9 arg
  have _s12 : ¬p 16 := fun arg => h583 hm _s11 arg
  have _s13 : ¬p 39 := fun arg => h57 hm arg _s12
  have _s14 : ¬p 5 := fun arg => h652 hm arg v0
  have _s15 : ¬p 41 := fun arg => h73 hm arg _s14 _s13 _s5
  have _s16 : ¬p 4 := fun arg => h522 hm _s15 arg
  have _s17 : ¬p 32 := fun arg => h26 hm arg _s16
  have _s18 : ¬p 44 := fun arg => h83 hm arg _s16
  have _s19 : p 33 := Classical.byContradiction (fun arg => h515 hm _s4 _s17 arg _s10)
  have _s20 : p 6 := Classical.byContradiction (fun arg => h29 hm _s19 arg)
  have _s21 : ¬p 7 := fun arg => h30 hm _s19 arg
  have _s22 : p 45 := Classical.byContradiction (fun arg => h528 hm arg _s20)
  exact h104 hm _s22 _s21 _s1 _s6 _s18

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 88 := fun arg => h653 hm arg
  exact h647 hm _s0 v0

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h654 hm arg
  exact h16 hm v0 _s0

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h654 hm arg
  exact h275 hm v0 _s0

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h654 hm arg
  exact h398 hm v0 _s0

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h654 hm arg
  exact h443 hm v0 _s0

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h654 hm arg
  exact h475 hm v0 _s0

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,40,41] := by
  intro v0 v1 v2
  have _s0 : p 4 := Classical.byContradiction (fun arg => h26 hm v0 arg)
  have _s1 : ¬p 5 := fun arg => h27 hm v0 arg
  have _s2 : p 41 := Classical.byContradiction (fun arg => h522 hm arg _s0)
  exact h73 hm _s2 _s1 v1 v2

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 88 := fun arg => h653 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h32 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h33 hm v0 arg
  have _s3 : p 87 := Classical.byContradiction (fun arg => h646 hm arg _s1)
  exact h498 hm _s3 _s2 _s0

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 71 := fun arg => h604 hm arg
  have _s1 : ¬p 81 := fun arg => h658 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h26 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h27 hm v0 arg
  have _s4 : ¬p 24 := fun arg => h342 hm _s0 _s2 arg
  have _s5 : p 80 := Classical.byContradiction (fun arg => h631 hm arg _s2)
  have _s6 : ¬p 82 := fun arg => h446 hm arg _s4
  exact h633 hm _s5 _s3 _s1 _s6

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,78] := by
  intro v0 v1
  have _s0 : ¬p 85 := fun arg => h659 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h29 hm v0 arg)
  have _s2 : ¬p 7 := fun arg => h30 hm v0 arg
  have _s3 : p 84 := Classical.byContradiction (fun arg => h640 hm arg _s1)
  have _s4 : ¬p 24 := fun arg => h402 hm v1 _s1 arg
  have _s5 : p 86 := Classical.byContradiction (fun arg => h480 hm _s3 _s2 _s0 arg)
  exact h478 hm _s5 _s4

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,80] := by
  intro v0 v1
  have _s0 : ¬p 34 := fun arg => h661 hm arg
  have _s1 : ¬p 32 := fun arg => h662 hm arg
  have _s2 : ¬p 76 := fun arg => h657 hm arg
  have _s3 : ¬p 33 := fun arg => h663 hm arg v0
  have _s4 : p 31 := Classical.byContradiction (fun arg => h515 hm arg _s1 _s3 _s0)
  have _s5 : p 2 := Classical.byContradiction (fun arg => h23 hm _s4 arg)
  have _s6 : ¬p 3 := fun arg => h24 hm _s4 arg
  have _s7 : p 75 := Classical.byContradiction (fun arg => h616 hm arg _s5)
  exact h619 hm _s7 _s6 _s2 v0 v1

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 54 := fun arg => h560 hm arg
  have _s1 : ¬p 71 := fun arg => h604 hm arg
  have _s2 : ¬p 42 := fun arg => h609 hm arg
  have _s3 : p 6 := Classical.byContradiction (fun arg => h400 hm v0 arg)
  have _s4 : p 24 := Classical.byContradiction (fun arg => h401 hm v0 arg)
  have _s5 : p 45 := Classical.byContradiction (fun arg => h528 hm arg _s3)
  have _s6 : ¬p 16 := fun arg => h165 hm _s0 _s3 arg
  have _s7 : ¬p 4 := fun arg => h342 hm _s1 arg _s4
  have _s8 : p 86 := Classical.byContradiction (fun arg => h641 hm arg _s4)
  have _s9 : ¬p 43 := fun arg => h81 hm arg _s6
  have _s10 : ¬p 44 := fun arg => h83 hm arg _s7
  have _s11 : ¬p 7 := fun arg => h643 hm arg _s8
  exact h104 hm _s5 _s11 _s2 _s9 _s10

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 77 := fun arg => h665 hm arg
  exact h663 hm v0 _s0

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80] := by
  intro v0
  have _s0 : ¬p 77 := fun arg => h665 hm arg
  exact h664 hm _s0 v0

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : ¬p 33 := fun arg => h666 hm arg
  have _s1 : ¬p 32 := fun arg => h662 hm arg
  have _s2 : ¬p 34 := fun arg => h661 hm arg
  exact h515 hm v0 _s1 _s0 _s2

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 79 := Classical.byContradiction (fun arg => h667 hm arg)
  exact h407 hm _s0 v0

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 79 := Classical.byContradiction (fun arg => h667 hm arg)
  exact h622 hm v0 _s0

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h668 hm arg)
  exact h23 hm _s0 v0

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 20 := Classical.byContradiction (fun arg => h669 hm arg)
  exact h535 hm v0 _s0

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 2 := Classical.byContradiction (fun arg => h671 hm arg)
  have _s1 : p 20 := Classical.byContradiction (fun arg => h669 hm arg)
  have _s2 : ¬p 52 := fun arg => h558 hm arg
  exact h159 hm _s2 _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h673 hm)

theorem decoded : (numeric data).relabel (decode 5 8) = specification 5 8 [] := by rfl

theorem covered : (specification 5 8 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 8) unsat

#print axioms covered

end Green28R06.Pair05x08

