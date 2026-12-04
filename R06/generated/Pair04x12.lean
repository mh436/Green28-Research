import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x12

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
   [-34,33],
   [-36,35],
   [12],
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
   [-40,7],
   [-40,-8],
   [40,-7,8],
   [-41,9],
   [-41,-10],
   [41,-9,10],
   [37,38,39,40,41],
   [-42,1],
   [-42,11],
   [42,-1,-11],
   [-42,2],
   [-42,12],
   [-43,1],
   [-43,13],
   [43,-1,-13],
   [-44,3],
   [-44,11]]

private def chunk2 : List (List Int) :=
  [[44,-3,-11],
   [-43,2,44],
   [-43,14,44],
   [-2,-14,-44],
   [-44,4,43],
   [-44,12,43],
   [-4,-12,-43],
   [-45,1],
   [-45,15],
   [45,-1,-15],
   [-46,3],
   [-46,13],
   [46,-3,-13],
   [-47,5],
   [-47,11],
   [47,-5,-11],
   [-45,2,46,47],
   [-45,16,46,47],
   [-2,-16,-46],
   [-2,-16,-47],
   [-46,4,45,47],
   [-46,14,45,47],
   [-4,-14,-45],
   [-4,-14,-47]]

private def chunk3 : List (List Int) :=
  [[-47,6,45,46],
   [-47,12,45,46],
   [-6,-12,-45],
   [-6,-12,-46],
   [-48,1],
   [-48,17],
   [48,-1,-17],
   [-49,3],
   [-49,15],
   [49,-3,-15],
   [-50,5],
   [-50,13],
   [50,-5,-13],
   [-51,7],
   [-51,11],
   [51,-7,-11],
   [-48,2,49,50,51],
   [-48,18,49,50,51],
   [-2,-18,-49],
   [-2,-18,-50],
   [-2,-18,-51],
   [-49,4,48,50,51],
   [-49,16,48,50,51],
   [-4,-16,-48]]

private def chunk4 : List (List Int) :=
  [[-4,-16,-50],
   [-4,-16,-51],
   [-50,6,48,49,51],
   [-50,14,48,49,51],
   [-6,-14,-48],
   [-6,-14,-49],
   [-6,-14,-51],
   [-51,8,48,49,50],
   [-51,12,48,49,50],
   [-8,-12,-48],
   [-8,-12,-49],
   [-8,-12,-50],
   [-52,1],
   [-52,19],
   [52,-1,-19],
   [-53,3],
   [-53,17],
   [53,-3,-17],
   [-54,5],
   [-54,15],
   [54,-5,-15],
   [-55,7],
   [-55,13],
   [55,-7,-13]]

private def chunk5 : List (List Int) :=
  [[-56,9],
   [-56,11],
   [56,-9,-11],
   [-52,2,53,54,55,56],
   [-52,20,53,54,55,56],
   [-2,-20,-53],
   [-2,-20,-54],
   [-2,-20,-55],
   [-2,-20,-56],
   [-53,4,52,54,55,56],
   [-53,18,52,54,55,56],
   [-4,-18,-52],
   [-4,-18,-54],
   [-4,-18,-55],
   [-4,-18,-56],
   [-54,6,52,53,55,56],
   [-54,16,52,53,55,56],
   [-6,-16,-52],
   [-6,-16,-53],
   [-6,-16,-55],
   [-6,-16,-56],
   [-55,8,52,53,54,56],
   [-55,14,52,53,54,56],
   [-8,-14,-52]]

private def chunk6 : List (List Int) :=
  [[-8,-14,-53],
   [-8,-14,-54],
   [-8,-14,-56],
   [-56,10,52,53,54,55],
   [-56,12,52,53,54,55],
   [-10,-12,-52],
   [-10,-12,-53],
   [-10,-12,-54],
   [-10,-12,-55],
   [-57,1],
   [-57,21],
   [57,-1,-21],
   [-58,3],
   [-58,19],
   [58,-3,-19],
   [-59,5],
   [-59,17],
   [59,-5,-17],
   [-60,7],
   [-60,15],
   [60,-7,-15],
   [-61,9],
   [-61,13],
   [61,-9,-13]]

private def chunk7 : List (List Int) :=
  [[-57,2,58,59,60,61],
   [-57,22,58,59,60,61],
   [-2,-22,-58],
   [-2,-22,-59],
   [-2,-22,-60],
   [-2,-22,-61],
   [-58,4,57,59,60,61],
   [-58,20,57,59,60,61],
   [-4,-20,-57],
   [-4,-20,-59],
   [-4,-20,-60],
   [-4,-20,-61],
   [-59,6,57,58,60,61],
   [-59,18,57,58,60,61],
   [-6,-18,-57],
   [-6,-18,-58],
   [-6,-18,-60],
   [-6,-18,-61],
   [-60,8,57,58,59,61],
   [-60,16,57,58,59,61],
   [-8,-16,-57],
   [-8,-16,-58],
   [-8,-16,-59],
   [-8,-16,-61]]

private def chunk8 : List (List Int) :=
  [[-61,10,57,58,59,60],
   [-61,14,57,58,59,60],
   [-10,-14,-57],
   [-10,-14,-58],
   [-10,-14,-59],
   [-10,-14,-60],
   [-62,1],
   [-62,23],
   [62,-1,-23],
   [-63,3],
   [-63,21],
   [63,-3,-21],
   [-64,5],
   [-64,19],
   [64,-5,-19],
   [-65,7],
   [-65,17],
   [65,-7,-17],
   [-66,9],
   [-66,15],
   [66,-9,-15],
   [-62,2,63,64,65,66],
   [-62,24,63,64,65,66],
   [-2,-24,-63]]

private def chunk9 : List (List Int) :=
  [[-2,-24,-64],
   [-2,-24,-65],
   [-2,-24,-66],
   [-63,4,62,64,65,66],
   [-63,22,62,64,65,66],
   [-4,-22,-62],
   [-4,-22,-64],
   [-4,-22,-65],
   [-4,-22,-66],
   [-64,6,62,63,65,66],
   [-64,20,62,63,65,66],
   [-6,-20,-62],
   [-6,-20,-63],
   [-6,-20,-65],
   [-6,-20,-66],
   [-65,8,62,63,64,66],
   [-65,18,62,63,64,66],
   [-8,-18,-62],
   [-8,-18,-63],
   [-8,-18,-64],
   [-8,-18,-66],
   [-66,10,62,63,64,65],
   [-66,16,62,63,64,65],
   [-10,-16,-62]]

private def chunk10 : List (List Int) :=
  [[-10,-16,-63],
   [-10,-16,-64],
   [-10,-16,-65],
   [-67,1],
   [-67,25],
   [67,-1,-25],
   [-68,3],
   [-68,23],
   [68,-3,-23],
   [-69,5],
   [-69,21],
   [69,-5,-21],
   [-70,7],
   [-70,19],
   [70,-7,-19],
   [-71,9],
   [-71,17],
   [71,-9,-17],
   [-67,2,68,69,70,71],
   [-67,26,68,69,70,71],
   [-2,-26,-68],
   [-2,-26,-69],
   [-2,-26,-70],
   [-2,-26,-71]]

private def chunk11 : List (List Int) :=
  [[-68,4,67,69,70,71],
   [-68,24,67,69,70,71],
   [-4,-24,-67],
   [-4,-24,-69],
   [-4,-24,-70],
   [-4,-24,-71],
   [-69,6,67,68,70,71],
   [-69,22,67,68,70,71],
   [-6,-22,-67],
   [-6,-22,-68],
   [-6,-22,-70],
   [-6,-22,-71],
   [-70,8,67,68,69,71],
   [-70,20,67,68,69,71],
   [-8,-20,-67],
   [-8,-20,-68],
   [-8,-20,-69],
   [-8,-20,-71],
   [-71,10,67,68,69,70],
   [-71,18,67,68,69,70],
   [-10,-18,-67],
   [-10,-18,-68],
   [-10,-18,-69],
   [-10,-18,-70]]

private def chunk12 : List (List Int) :=
  [[-72,1],
   [-72,27],
   [72,-1,-27],
   [-73,3],
   [-73,25],
   [73,-3,-25],
   [-74,5],
   [-74,23],
   [74,-5,-23],
   [-75,7],
   [-75,21],
   [75,-7,-21],
   [-76,9],
   [-76,19],
   [76,-9,-19],
   [-72,2,73,74,75,76],
   [-72,28,73,74,75,76],
   [-2,-28,-73],
   [-2,-28,-74],
   [-2,-28,-75],
   [-2,-28,-76],
   [-73,4,72,74,75,76],
   [-73,26,72,74,75,76],
   [-4,-26,-72]]

private def chunk13 : List (List Int) :=
  [[-4,-26,-74],
   [-4,-26,-75],
   [-4,-26,-76],
   [-74,6,72,73,75,76],
   [-74,24,72,73,75,76],
   [-6,-24,-72],
   [-6,-24,-73],
   [-6,-24,-75],
   [-6,-24,-76],
   [-75,8,72,73,74,76],
   [-75,22,72,73,74,76],
   [-8,-22,-72],
   [-8,-22,-73],
   [-8,-22,-74],
   [-8,-22,-76],
   [-76,10,72,73,74,75],
   [-76,20,72,73,74,75],
   [-10,-20,-72],
   [-10,-20,-73],
   [-10,-20,-74],
   [-10,-20,-75],
   [-77,1],
   [-77,29],
   [77,-1,-29]]

private def chunk14 : List (List Int) :=
  [[-78,3],
   [-78,27],
   [78,-3,-27],
   [-79,5],
   [-79,25],
   [79,-5,-25],
   [-80,7],
   [-80,23],
   [80,-7,-23],
   [-81,9],
   [-81,21],
   [81,-9,-21],
   [-77,2,78,79,80,81],
   [-77,30,78,79,80,81],
   [-2,-30,-78],
   [-2,-30,-79],
   [-2,-30,-80],
   [-2,-30,-81],
   [-78,4,77,79,80,81],
   [-78,28,77,79,80,81],
   [-4,-28,-77],
   [-4,-28,-79],
   [-4,-28,-80],
   [-4,-28,-81]]

private def chunk15 : List (List Int) :=
  [[-79,6,77,78,80,81],
   [-79,26,77,78,80,81],
   [-6,-26,-77],
   [-6,-26,-78],
   [-6,-26,-80],
   [-6,-26,-81],
   [-80,8,77,78,79,81],
   [-80,24,77,78,79,81],
   [-8,-24,-77],
   [-8,-24,-78],
   [-8,-24,-79],
   [-8,-24,-81],
   [-81,10,77,78,79,80],
   [-81,22,77,78,79,80],
   [-10,-22,-77],
   [-10,-22,-78],
   [-10,-22,-79],
   [-10,-22,-80],
   [-82,1],
   [-82,31],
   [82,-1,-31],
   [-83,3],
   [-83,29],
   [83,-3,-29]]

private def chunk16 : List (List Int) :=
  [[-84,5],
   [-84,27],
   [84,-5,-27],
   [-85,7],
   [-85,25],
   [85,-7,-25],
   [-86,9],
   [-86,23],
   [86,-9,-23],
   [-82,2,83,84,85,86],
   [-82,32,83,84,85,86],
   [-2,-32,-83],
   [-2,-32,-84],
   [-2,-32,-85],
   [-2,-32,-86],
   [-83,4,82,84,85,86],
   [-83,30,82,84,85,86],
   [-4,-30,-82],
   [-4,-30,-84],
   [-4,-30,-85],
   [-4,-30,-86],
   [-84,6,82,83,85,86],
   [-84,28,82,83,85,86],
   [-6,-28,-82]]

private def chunk17 : List (List Int) :=
  [[-6,-28,-83],
   [-6,-28,-85],
   [-6,-28,-86],
   [-85,8,82,83,84,86],
   [-85,26,82,83,84,86],
   [-8,-26,-82],
   [-8,-26,-83],
   [-8,-26,-84],
   [-8,-26,-86],
   [-86,10,82,83,84,85],
   [-86,24,82,83,84,85],
   [-10,-24,-82],
   [-10,-24,-83],
   [-10,-24,-84],
   [-10,-24,-85],
   [-87,1],
   [-87,33],
   [87,-1,-33],
   [-88,3],
   [-88,31],
   [88,-3,-31],
   [-89,5],
   [-89,29],
   [89,-5,-29]]

private def chunk18 : List (List Int) :=
  [[-90,7],
   [-90,27],
   [90,-7,-27],
   [-91,9],
   [-91,25],
   [91,-9,-25],
   [-87,2,88,89,90,91],
   [-87,34,88,89,90,91],
   [-2,-34,-88],
   [-2,-34,-89],
   [-2,-34,-90],
   [-2,-34,-91],
   [-88,4,87,89,90,91],
   [-88,32,87,89,90,91],
   [-4,-32,-87],
   [-4,-32,-89],
   [-4,-32,-90],
   [-4,-32,-91],
   [-89,6,87,88,90,91],
   [-89,30,87,88,90,91],
   [-6,-30,-87],
   [-6,-30,-88],
   [-6,-30,-90],
   [-6,-30,-91]]

private def chunk19 : List (List Int) :=
  [[-90,8,87,88,89,91],
   [-90,28,87,88,89,91],
   [-8,-28,-87],
   [-8,-28,-88],
   [-8,-28,-89],
   [-8,-28,-91],
   [-91,10,87,88,89,90],
   [-91,26,87,88,89,90],
   [-10,-26,-87],
   [-10,-26,-88],
   [-10,-26,-89],
   [-10,-26,-90],
   [-92,1],
   [-92,35],
   [92,-1,-35],
   [-93,3],
   [-93,33],
   [93,-3,-33],
   [-94,5],
   [-94,31],
   [94,-5,-31],
   [-95,7],
   [-95,29],
   [95,-7,-29]]

private def chunk20 : List (List Int) :=
  [[-96,9],
   [-96,27],
   [96,-9,-27],
   [-92,2,93,94,95,96],
   [-92,36,93,94,95,96],
   [-2,-36,-93],
   [-2,-36,-94],
   [-2,-36,-95],
   [-2,-36,-96],
   [-93,4,92,94,95,96],
   [-93,34,92,94,95,96],
   [-4,-34,-92],
   [-4,-34,-94],
   [-4,-34,-95],
   [-4,-34,-96],
   [-94,6,92,93,95,96],
   [-94,32,92,93,95,96],
   [-6,-32,-92],
   [-6,-32,-93],
   [-6,-32,-95],
   [-6,-32,-96],
   [-95,8,92,93,94,96],
   [-95,30,92,93,94,96],
   [-8,-30,-92]]

private def chunk21 : List (List Int) :=
  [[-8,-30,-93],
   [-8,-30,-94],
   [-8,-30,-96],
   [-96,10,92,93,94,95],
   [-96,28,92,93,94,95],
   [-10,-28,-92],
   [-10,-28,-93],
   [-10,-28,-94],
   [-10,-28,-95],
   [-97,3],
   [-97,35],
   [97,-3,-35],
   [-98,5],
   [-98,33],
   [98,-5,-33],
   [-99,7],
   [-99,31],
   [99,-7,-31],
   [-100,9],
   [-100,29],
   [100,-9,-29],
   [-97,4,98,99,100],
   [-97,36,98,99,100],
   [-4,-36,-98]]

private def chunk22 : List (List Int) :=
  [[-4,-36,-99],
   [-4,-36,-100],
   [-98,6,97,99,100],
   [-98,34,97,99,100],
   [-6,-34,-97],
   [-6,-34,-99],
   [-6,-34,-100],
   [-99,8,97,98,100],
   [-99,32,97,98,100],
   [-8,-32,-97],
   [-8,-32,-98],
   [-8,-32,-100],
   [-100,10,97,98,99],
   [-100,30,97,98,99],
   [-10,-30,-97],
   [-10,-30,-98],
   [-10,-30,-99],
   [-101,5],
   [-101,35],
   [101,-5,-35],
   [-102,7],
   [-102,33],
   [102,-7,-33],
   [-103,9]]

private def chunk23 : List (List Int) :=
  [[-103,31],
   [103,-9,-31],
   [-101,6,102,103],
   [-101,36,102,103],
   [-6,-36,-102],
   [-6,-36,-103],
   [-102,8,101,103],
   [-102,34,101,103],
   [-8,-34,-101],
   [-8,-34,-103],
   [-103,10,101,102],
   [-103,32,101,102],
   [-10,-32,-101],
   [-10,-32,-102],
   [-104,7],
   [-104,35],
   [104,-7,-35],
   [-105,9],
   [-105,33],
   [105,-9,-33],
   [-104,8,105],
   [-104,36,105],
   [-8,-36,-105],
   [-105,10,104]]

private def chunk24 : List (List Int) :=
  [[-105,34,104],
   [-10,-34,-104],
   [-106,9],
   [-106,35],
   [106,-9,-35],
   [-106,10],
   [-106,36]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-2] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,3] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-4] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,5] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-6] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-5,6] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,7] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-8] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-10] := hm 1 11 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38,39,40,41] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-11] := hm 1 16 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,13] := hm 1 20 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-13] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3,-11] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-44] := hm 2 3 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,4,43] := hm 2 4 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-43] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,15] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-15] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,13] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,-13] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,5] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5,-11] := hm 2 15 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-46] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-47] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,4,45,47] := hm 2 20 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,6,45,46] := hm 3 0 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-45] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-46] := hm 3 3 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,17] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-17] := hm 3 6 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-15] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,5] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,13] := hm 3 11 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,7] := hm 3 13 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-7,-11] := hm 3 15 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-49] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-50] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-51] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,4,48,50,51] := hm 3 21 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-48] := hm 4 9 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-49] := hm 4 10 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-50] := hm 4 11 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-19] := hm 4 14 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-17] := hm 4 17 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-5,-15] := hm 4 20 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7,-13] := hm 4 23 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-9,-11] := hm 5 2 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-53] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-54] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-55] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-56] := hm 5 8 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-56] := hm 5 14 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-56] := hm 5 20 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-56] := hm 6 2 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-52] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-53] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-54] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-55] := hm 6 8 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-21] := hm 6 11 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,19] := hm 6 13 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,17] := hm 6 16 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,13] := hm 6 22 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-9,-13] := hm 6 23 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,22,58,59,60,61] := hm 7 1 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-59] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-60] := hm 7 4 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-61] := hm 7 5 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,57,58,60,61] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,57,58,60,61] := hm 7 13 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,8,57,58,59,61] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,16,57,58,59,61] := hm 7 19 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,14,57,58,59,60] := hm 8 1 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-57] := hm 8 2 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-59] := hm 8 4 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-60] := hm 8 5 _ rfl

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-1,-23] := hm 8 8 _ rfl

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,19] := hm 8 13 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,17] := hm 8 16 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-9,-15] := hm 8 20 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,24,63,64,65,66] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-63] := hm 8 23 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-65] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-66] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,4,62,64,65,66] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,62,64,65,66] := hm 9 4 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,8,62,63,64,66] := hm 9 15 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,62,63,64,66] := hm 9 16 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,16,62,63,64,65] := hm 9 22 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-62] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-63] := hm 10 0 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-65] := hm 10 2 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-25] := hm 10 5 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,19] := hm 10 13 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,17] := hm 10 16 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-9,-17] := hm 10 17 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,26,68,69,70,71] := hm 10 19 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-68] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-69] := hm 10 21 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-71] := hm 10 23 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,4,67,69,70,71] := hm 11 0 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,24,67,69,70,71] := hm 11 1 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,67,68,70,71] := hm 11 6 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,67,68,70,71] := hm 11 7 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,18,67,68,69,70] := hm 11 19 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-67] := hm 11 20 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-68] := hm 11 21 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-69] := hm 11 22 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,27] := hm 12 1 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-1,-27] := hm 12 2 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,19] := hm 12 13 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,28,73,74,75,76] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-74] := hm 12 18 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 12 19 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,72,74,75,76] := hm 12 21 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,26,72,74,75,76] := hm 12 22 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,72,73,75,76] := hm 13 3 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,24,72,73,75,76] := hm 13 4 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,73,74,76] := hm 13 9 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,22,72,73,74,76] := hm 13 10 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,29] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-1,-29] := hm 13 23 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,27] := hm 14 1 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-9,-21] := hm 14 11 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 14 14 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-79] := hm 14 15 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 14 16 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-81] := hm 14 17 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-77] := hm 15 14 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-78] := hm 15 15 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-79] := hm 15 16 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-80] := hm 15 17 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-1,-31] := hm 15 20 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,29] := hm 15 22 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,27] := hm 16 1 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-9,-23] := hm 16 8 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-85] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-86] := hm 16 14 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-82] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-83] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-84] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-85] := hm 17 14 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,33] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-1,-33] := hm 17 17 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,29] := hm 17 22 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,27] := hm 18 1 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-9,-25] := hm 18 5 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 18 8 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 18 9 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 18 10 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-91] := hm 18 11 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-87] := hm 19 8 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-88] := hm 19 9 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-89] := hm 19 10 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-90] := hm 19 11 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-1,-35] := hm 19 14 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-3,-33] := hm 19 17 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-5,-31] := hm 19 20 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-7,-29] := hm 19 23 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-9,-27] := hm 20 2 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-93] := hm 20 5 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-94] := hm 20 6 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-95] := hm 20 7 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 20 8 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-92] := hm 20 11 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-92] := hm 20 17 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-92] := hm 20 23 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,3] := hm 21 9 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-3,-35] := hm 21 11 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,5] := hm 21 12 _ rfl

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,33] := hm 21 13 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-5,-33] := hm 21 14 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,31] := hm 21 16 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-7,-31] := hm 21 17 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,29] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-9,-29] := hm 21 20 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-98] := hm 21 23 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-99] := hm 22 0 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-100] := hm 22 1 _ rfl

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,34,97,99,100] := hm 22 3 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,8,97,98,100] := hm 22 7 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-97] := hm 22 14 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-98] := hm 22 15 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-99] := hm 22 16 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,5] := hm 22 17 _ rfl

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-5,-35] := hm 22 19 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,33] := hm 22 21 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-7,-33] := hm 22 22 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,31] := hm 23 0 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-9,-31] := hm 23 1 _ rfl

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,6,102,103] := hm 23 2 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-102] := hm 23 4 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-103] := hm 23 5 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,8,101,103] := hm 23 6 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-101] := hm 23 12 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-102] := hm 23 13 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,7] := hm 23 14 _ rfl

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-7,-35] := hm 23 16 _ rfl

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,33] := hm 23 18 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-9,-33] := hm 23 19 _ rfl

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,8,105] := hm 23 20 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-105] := hm 23 22 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-104] := hm 24 1 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-9,-35] := hm 24 4 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h8 hm _s0 v0

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h20 hm _s0 v0

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h24 hm v0 _s0

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h36 hm v0 _s0

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,39,40] := by
  intro v0 v1 v2
  have _s0 : ¬p 36 := fun arg => h588 hm arg
  have _s1 : ¬p 40 := fun arg => h589 hm arg
  exact h38 hm _s0 v0 v1 v2 _s1

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h586 hm arg)
  exact h41 hm v0 _s0 _s1

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h46 hm v0 _s0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h586 hm arg)
  exact h49 hm v0 v1 _s0

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h52 hm _s0 v0 v1

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-43] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h58 hm v0 _s0 v1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h586 hm arg)
  exact h64 hm v0 v1 _s0

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h67 hm _s0 v0 v1

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h68 hm _s0 v0 v1

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-45] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h75 hm v0 _s0 v1

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h586 hm arg)
  exact h88 hm v0 v1 _s0

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h91 hm _s0 v0 v1

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h92 hm _s0 v0 v1

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-48] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h106 hm v0 _s0 v1

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-49] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h107 hm v0 _s0 v1

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-50] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h586 hm arg)
  exact h123 hm v0 _s0 _s1

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 55 := Classical.byContradiction (fun arg => h611 hm arg)
  exact h129 hm _s0 v0 _s1

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 55 := Classical.byContradiction (fun arg => h611 hm arg)
  exact h135 hm v0 v1 _s0

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 55 := Classical.byContradiction (fun arg => h611 hm arg)
  exact h141 hm v0 v1 _s0

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 55 := Classical.byContradiction (fun arg => h611 hm arg)
  exact h147 hm v0 v1 _s0

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h150 hm _s0 _s1 v0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 51 := fun arg => h619 hm arg
  exact h610 hm _s0 v0

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h151 hm _s0 _s1 v0

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h152 hm _s0 _s1 v0

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h153 hm _s0 _s1 v0

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h620 hm arg
  exact h158 hm v0 _s0

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h168 hm v0 _s0 v1

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,22,59,60,61] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h625 hm arg
  exact h170 hm v0 v1 _s0 v2 v3 v4

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h172 hm _s0 v0 v1

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h173 hm _s0 v0 v1

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h174 hm _s0 v0 v1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,57,60,61] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h625 hm arg
  exact h181 hm v0 v1 v2 _s0 v3 v4

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,57,60,61] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h625 hm arg
  exact h182 hm v0 v1 v2 _s0 v3 v4

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,8,57,59,61] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h625 hm arg
  exact h187 hm v0 v1 v2 _s0 v3 v4

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,16,57,59,61] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h625 hm arg
  exact h188 hm v0 v1 v2 _s0 v3 v4

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,14,57,59,60] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h625 hm arg
  exact h194 hm v0 v1 v2 _s0 v3 v4

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-57] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h195 hm _s0 v0 v1

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-59] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h197 hm _s0 v0 v1

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-60] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h198 hm _s0 v0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h201 hm v0 _s0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h620 hm arg
  exact h206 hm v0 _s0

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h213 hm v0 _s0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,24,63,65,66] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h640 hm arg
  exact h215 hm v0 v1 v2 _s0 v3 v4

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h216 hm _s0 v0 v1

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h218 hm _s0 v0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h219 hm _s0 v0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,4,62,65,66] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h640 hm arg
  exact h220 hm v0 v1 v2 _s0 v3 v4

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,62,65,66] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h640 hm arg
  exact h221 hm v0 v1 v2 _s0 v3 v4

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,8,62,63,66] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h640 hm arg
  exact h232 hm v0 v1 v2 v3 _s0 v4

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,62,63,66] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h640 hm arg
  exact h233 hm v0 v1 v2 v3 _s0 v4

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,16,62,63,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h640 hm arg
  exact h239 hm v0 v1 v2 v3 _s0 v4

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-62] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h240 hm _s0 v0 v1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-63] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-65] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h246 hm v0 _s0 v1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h620 hm arg
  exact h254 hm v0 _s0

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h258 hm v0 _s0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,26,68,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h655 hm arg
  exact h260 hm v0 v1 v2 v3 _s0 v4

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h261 hm _s0 v0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h262 hm _s0 v0 v1

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h264 hm _s0 v0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,4,67,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h655 hm arg
  exact h265 hm v0 v1 v2 v3 _s0 v4

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,24,67,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h655 hm arg
  exact h266 hm v0 v1 v2 v3 _s0 v4

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,67,68,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h655 hm arg
  exact h271 hm v0 v1 v2 v3 _s0 v4

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,67,68,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h655 hm arg
  exact h272 hm v0 v1 v2 v3 _s0 v4

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,18,67,68,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h655 hm arg
  exact h284 hm v0 v1 v2 v3 v4 _s0

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-67] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h285 hm _s0 v0 v1

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-68] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h286 hm _s0 v0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-69] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h287 hm _s0 v0 v1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h291 hm v0 _s0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h620 hm arg
  exact h302 hm v0 _s0

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,28,73,74,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h670 hm arg
  exact h305 hm v0 v1 v2 v3 v4 _s0

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h306 hm _s0 v0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h307 hm _s0 v0 v1

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h308 hm _s0 v0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,72,74,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h670 hm arg
  exact h310 hm v0 v1 v2 v3 v4 _s0

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,26,72,74,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h670 hm arg
  exact h311 hm v0 v1 v2 v3 v4 _s0

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,72,73,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h670 hm arg
  exact h316 hm v0 v1 v2 v3 v4 _s0

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,24,72,73,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h670 hm arg
  exact h317 hm v0 v1 v2 v3 v4 _s0

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,73,74] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h670 hm arg
  exact h322 hm v0 v1 v2 v3 v4 _s0

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,22,72,73,74] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h670 hm arg
  exact h323 hm v0 v1 v2 v3 v4 _s0

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h336 hm v0 _s0 v1

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h348 hm v0 _s0 v1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h351 hm _s0 v0 v1

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h352 hm _s0 v0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h353 hm _s0 v0 v1

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h354 hm _s0 v0 v1

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-77] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h375 hm _s0 v0 v1

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-78] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h376 hm _s0 v0 v1

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-79] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h377 hm _s0 v0 v1

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-80] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h378 hm _s0 v0 v1

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h381 hm v0 _s0 v1

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h393 hm v0 _s0 v1

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-82] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h420 hm _s0 v0 v1

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-83] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h421 hm _s0 v0 v1

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-84] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h422 hm _s0 v0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-85] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h423 hm _s0 v0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  exact h426 hm v0 _s0 v1

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h438 hm v0 _s0 v1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h441 hm _s0 v0 v1

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h442 hm _s0 v0 v1

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h443 hm _s0 v0 v1

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h444 hm _s0 v0 v1

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-87] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h465 hm _s0 v0 v1

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-88] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h466 hm _s0 v0 v1

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-89] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h467 hm _s0 v0 v1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-90] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h468 hm _s0 v0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h584 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h587 hm arg)
  exact h471 hm v0 _s0 _s1

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h483 hm v0 _s0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h486 hm _s0 _s1 v0

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h487 hm _s0 _s1 v0

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h488 hm _s0 _s1 v0

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h489 hm _s0 _s1 v0

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 95 := fun arg => h716 hm arg
  exact h712 hm _s0 v0

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h717 hm arg
  exact h16 hm v0 _s0

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h717 hm arg
  exact h290 hm v0 _s0

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h717 hm arg
  exact h338 hm v0 _s0

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h717 hm arg
  exact h386 hm v0 _s0

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h717 hm arg
  exact h434 hm v0 _s0

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h711 hm arg)
  exact h492 hm v0 v1 _s0

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h711 hm arg)
  exact h498 hm v0 v1 _s0

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h711 hm arg)
  exact h504 hm v0 v1 _s0

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-3] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h587 hm arg)
  exact h516 hm v0 v1 _s0

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-29] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h525 hm v0 _s0 v1

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-98] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h528 hm v0 _s0 v1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-99] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h529 hm v0 _s0 v1

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-100] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h530 hm v0 _s0 v1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-97] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h543 hm _s0 v0 v1

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-98] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h544 hm _s0 v0 v1

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-99] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h545 hm _s0 v0 v1

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-5] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h587 hm arg)
  exact h548 hm v0 v1 _s0

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-31] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h554 hm v0 _s0 v1

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-102] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h557 hm v0 _s0 v1

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-103] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h558 hm v0 _s0 v1

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-101] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h565 hm _s0 v0 v1

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-102] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h566 hm _s0 v0 v1

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-7] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h587 hm arg)
  exact h569 hm v0 v1 _s0

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-33] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  exact h572 hm v0 _s0 v1

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-105] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h575 hm v0 _s0 v1

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-104] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h578 hm _s0 v0 v1

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h585 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h587 hm arg)
  exact h581 hm v0 _s0 _s1

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-7,-105] := by
  intro v0 v1 v2
  have _s0 : ¬p 92 := fun arg => h713 hm arg
  have _s1 : ¬p 94 := fun arg => h715 hm arg
  have _s2 : ¬p 93 := fun arg => h714 hm arg
  have _s3 : ¬p 28 := fun arg => h480 hm _s1 v1 arg
  have _s4 : ¬p 99 := fun arg => h524 hm arg _s3
  have _s5 : p 32 := Classical.byContradiction (fun arg => h571 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h474 hm _s0 arg _s5
  have _s7 : ¬p 96 := fun arg => h514 hm arg _s6
  have _s8 : ¬p 7 := fun arg => h742 hm arg v2
  have _s9 : ¬p 4 := fun arg => h477 hm _s2 arg v0
  have _s10 : p 98 := Classical.byContradiction (fun arg => h522 hm arg v1 v0)
  have _s11 : ¬p 97 := fun arg => h517 hm arg _s9
  exact h536 hm _s10 _s8 _s7 _s11 _s4

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,-105] := by
  intro v0 v1
  have _s0 : ¬p 92 := fun arg => h713 hm arg
  have _s1 : ¬p 94 := fun arg => h715 hm arg
  have _s2 : p 32 := Classical.byContradiction (fun arg => h571 hm v1 arg)
  have _s3 : ¬p 2 := fun arg => h474 hm _s0 arg _s2
  have _s4 : ¬p 96 := fun arg => h514 hm arg _s3
  have _s5 : ¬p 7 := fun arg => h742 hm arg v1
  have _s6 : p 6 := Classical.byContradiction (fun arg => h567 hm v0 arg)
  have _s7 : ¬p 33 := fun arg => h743 hm arg v0
  have _s8 : ¬p 28 := fun arg => h480 hm _s1 _s6 arg
  have _s9 : p 101 := Classical.byContradiction (fun arg => h551 hm arg _s6 _s2)
  have _s10 : ¬p 99 := fun arg => h524 hm arg _s8
  have _s11 : ¬p 30 := fun arg => h745 hm arg _s6 v1
  have _s12 : ¬p 98 := fun arg => h521 hm arg _s11
  have _s13 : ¬p 102 := fun arg => h553 hm arg _s11
  have _s14 : ¬p 97 := fun arg => h532 hm arg _s7 _s4 _s12 _s10
  have _s15 : p 100 := Classical.byContradiction (fun arg => h559 hm _s9 _s5 arg _s13)
  have _s16 : ¬p 4 := fun arg => h519 hm _s14 arg _s2
  exact h546 hm _s15 _s16

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 92 := fun arg => h713 hm arg
  have _s1 : ¬p 53 := fun arg => h622 hm arg
  have _s2 : p 32 := Classical.byContradiction (fun arg => h571 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h474 hm _s0 arg _s2
  have _s4 : ¬p 37 := fun arg => h26 hm arg _s3
  have _s5 : ¬p 45 := fun arg => h59 hm arg _s3
  have _s6 : ¬p 103 := fun arg => h746 hm arg v0
  have _s7 : ¬p 6 := fun arg => h740 hm _s6 arg
  have _s8 : ¬p 39 := fun arg => h32 hm arg _s7
  have _s9 : p 38 := Classical.byContradiction (fun arg => h590 hm _s4 arg _s8)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h29 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h30 hm _s9 arg
  have _s12 : p 46 := Classical.byContradiction (fun arg => h597 hm arg _s10)
  have _s13 : ¬p 14 := fun arg => h117 hm _s1 _s10 arg
  have _s14 : p 44 := Classical.byContradiction (fun arg => h73 hm _s12 _s11 arg _s5)
  exact h57 hm _s14 _s13

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 104 := fun arg => h747 hm arg
  exact h741 hm _s0 v0

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h748 hm arg
  exact h19 hm v0 _s0

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h748 hm arg
  exact h425 hm v0 _s0

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h748 hm arg
  exact h518 hm v0 _s0

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h748 hm arg
  exact h550 hm v0 _s0

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,103] := by
  intro v0 v1
  have _s0 : ¬p 101 := fun arg => h752 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h29 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h30 hm v0 arg
  have _s3 : p 100 := Classical.byContradiction (fun arg => h734 hm arg _s1)
  exact h555 hm _s3 _s2 _s0 v1

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,7] := by
  intro v0 v1
  have _s0 : ¬p 52 := fun arg => h621 hm arg
  have _s1 : ¬p 50 := fun arg => h86 hm arg v1
  have _s2 : ¬p 39 := fun arg => h32 hm arg v1
  have _s3 : p 37 := Classical.byContradiction (fun arg => h590 hm arg v0 _s2)
  have _s4 : p 2 := Classical.byContradiction (fun arg => h26 hm _s3 arg)
  have _s5 : ¬p 3 := fun arg => h27 hm _s3 arg
  have _s6 : p 43 := Classical.byContradiction (fun arg => h593 hm arg _s4)
  have _s7 : ¬p 16 := fun arg => h114 hm _s0 _s4 arg
  have _s8 : p 42 := Classical.byContradiction (fun arg => h53 hm _s6 _s5 arg)
  have _s9 : ¬p 47 := fun arg => h78 hm arg _s7
  have _s10 : p 12 := Classical.byContradiction (fun arg => h45 hm _s8 arg)
  have _s11 : p 45 := Classical.byContradiction (fun arg => h61 hm arg _s4 _s10)
  have _s12 : ¬p 5 := fun arg => h601 hm arg _s11
  have _s13 : ¬p 4 := fun arg => h31 hm v0 arg _s12
  have _s14 : ¬p 46 := fun arg => h62 hm arg _s13
  have _s15 : ¬p 49 := fun arg => h83 hm arg _s13
  have _s16 : p 44 := Classical.byContradiction (fun arg => h69 hm _s11 _s5 arg _s14)
  have _s17 : ¬p 48 := fun arg => h94 hm arg _s5 _s9 _s15 _s1
  have _s18 : p 14 := Classical.byContradiction (fun arg => h57 hm _s16 arg)
  exact h82 hm _s17 _s4 _s18

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 93 := fun arg => h714 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h29 hm v0 arg)
  have _s2 : p 102 := Classical.byContradiction (fun arg => h753 hm v0 arg)
  have _s3 : ¬p 30 := fun arg => h477 hm _s0 _s1 arg
  exact h553 hm _s2 _s3

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h755 hm arg
  exact h754 hm _s0 v0

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h603 hm v0 _s0

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h756 hm arg)
  have _s1 : ¬p 54 := fun arg => h623 hm arg
  exact h120 hm _s1 _s0 v0

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h756 hm arg)
  have _s1 : ¬p 94 := fun arg => h715 hm arg
  exact h480 hm _s1 _s0 v0

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h740 hm v0 _s0

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 50 := Classical.byContradiction (fun arg => h757 hm arg)
  exact h606 hm v0 _s0

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h758 hm arg
  exact h9 hm v0 _s0

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h758 hm arg
  exact h45 hm v0 _s0

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h758 hm arg
  exact h60 hm v0 _s0

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h758 hm arg
  exact h84 hm v0 _s0

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h758 hm arg
  exact h167 hm v0 _s0

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h759 hm arg
  exact h17 hm v0 _s0

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h759 hm arg
  exact h335 hm v0 _s0

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h759 hm arg
  exact h383 hm v0 _s0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h759 hm arg
  exact h431 hm v0 _s0

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h759 hm arg
  exact h524 hm v0 _s0

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 103 := Classical.byContradiction (fun arg => h760 hm arg)
  have _s1 : ¬p 104 := fun arg => h747 hm arg
  exact h573 hm _s0 v0 _s1

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h772 hm arg)
  exact h33 hm v0 _s0

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h772 hm arg)
  exact h607 hm _s0 v0

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h772 hm arg)
  exact h608 hm _s0 v0

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : ¬p 39 := fun arg => h773 hm arg
  have _s1 : ¬p 38 := fun arg => h755 hm arg
  exact h590 hm v0 _s1 _s0

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 47 := fun arg => h774 hm arg
  exact h602 hm _s0 v0

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h776 hm arg)
  exact h26 hm _s0 v0

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h776 hm arg)
  exact h27 hm _s0 v0

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h777 hm arg
  exact h161 hm v0 _s0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h777 hm arg
  exact h209 hm v0 _s0

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h777 hm arg
  exact h257 hm v0 _s0

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h778 hm arg)
  exact h593 hm v0 _s0

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h778 hm arg)
  exact h726 hm v0 _s0

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h778 hm arg)
  have _s1 : ¬p 48 := fun arg => h775 hm arg
  exact h82 hm _s1 _s0 v0

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 43 := Classical.byContradiction (fun arg => h783 hm arg)
  have _s1 : ¬p 3 := fun arg => h779 hm arg
  have _s2 : ¬p 42 := fun arg => h763 hm arg
  exact h53 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h786 hm)

theorem decoded : (numeric data).relabel (decode 4 12) = specification 4 12 [] := by rfl

theorem covered : (specification 4 12 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 12) unsat

#print axioms covered

end Green28R06.Pair04x12

