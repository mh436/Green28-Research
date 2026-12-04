import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x08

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
   [-32,31],
   [16],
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
   [-38,11],
   [-38,-12],
   [38,-11,12],
   [-39,13],
   [-39,-14],
   [39,-13,14],
   [33,34,35,36,37,38,39],
   [-40,1],
   [-40,15],
   [40,-1,-15],
   [-40,2],
   [-40,16],
   [-41,1]]

private def chunk2 : List (List Int) :=
  [[-41,17],
   [41,-1,-17],
   [-42,3],
   [-42,15],
   [42,-3,-15],
   [-41,2,42],
   [-41,18,42],
   [-2,-18,-42],
   [-42,4,41],
   [-42,16,41],
   [-4,-16,-41],
   [-43,1],
   [-43,19],
   [43,-1,-19],
   [-44,3],
   [-44,17],
   [44,-3,-17],
   [-45,5],
   [-45,15],
   [45,-5,-15],
   [-43,2,44,45],
   [-43,20,44,45],
   [-2,-20,-44],
   [-2,-20,-45]]

private def chunk3 : List (List Int) :=
  [[-44,4,43,45],
   [-44,18,43,45],
   [-4,-18,-43],
   [-4,-18,-45],
   [-45,6,43,44],
   [-45,16,43,44],
   [-6,-16,-43],
   [-6,-16,-44],
   [-46,1],
   [-46,21],
   [46,-1,-21],
   [-47,3],
   [-47,19],
   [47,-3,-19],
   [-48,5],
   [-48,17],
   [48,-5,-17],
   [-49,7],
   [-49,15],
   [49,-7,-15],
   [-46,2,47,48,49],
   [-46,22,47,48,49],
   [-2,-22,-47],
   [-2,-22,-48]]

private def chunk4 : List (List Int) :=
  [[-2,-22,-49],
   [-47,4,46,48,49],
   [-47,20,46,48,49],
   [-4,-20,-46],
   [-4,-20,-48],
   [-4,-20,-49],
   [-48,6,46,47,49],
   [-48,18,46,47,49],
   [-6,-18,-46],
   [-6,-18,-47],
   [-6,-18,-49],
   [-49,8,46,47,48],
   [-49,16,46,47,48],
   [-8,-16,-46],
   [-8,-16,-47],
   [-8,-16,-48],
   [-50,1],
   [-50,23],
   [50,-1,-23],
   [-51,3],
   [-51,21],
   [51,-3,-21],
   [-52,5],
   [-52,19]]

private def chunk5 : List (List Int) :=
  [[52,-5,-19],
   [-53,7],
   [-53,17],
   [53,-7,-17],
   [-54,9],
   [-54,15],
   [54,-9,-15],
   [-50,2,51,52,53,54],
   [-50,24,51,52,53,54],
   [-2,-24,-51],
   [-2,-24,-52],
   [-2,-24,-53],
   [-2,-24,-54],
   [-51,4,50,52,53,54],
   [-51,22,50,52,53,54],
   [-4,-22,-50],
   [-4,-22,-52],
   [-4,-22,-53],
   [-4,-22,-54],
   [-52,6,50,51,53,54],
   [-52,20,50,51,53,54],
   [-6,-20,-50],
   [-6,-20,-51],
   [-6,-20,-53]]

private def chunk6 : List (List Int) :=
  [[-6,-20,-54],
   [-53,8,50,51,52,54],
   [-53,18,50,51,52,54],
   [-8,-18,-50],
   [-8,-18,-51],
   [-8,-18,-52],
   [-8,-18,-54],
   [-54,10,50,51,52,53],
   [-54,16,50,51,52,53],
   [-10,-16,-50],
   [-10,-16,-51],
   [-10,-16,-52],
   [-10,-16,-53],
   [-55,1],
   [-55,25],
   [55,-1,-25],
   [-56,3],
   [-56,23],
   [56,-3,-23],
   [-57,5],
   [-57,21],
   [57,-5,-21],
   [-58,7],
   [-58,19]]

private def chunk7 : List (List Int) :=
  [[58,-7,-19],
   [-59,9],
   [-59,17],
   [59,-9,-17],
   [-60,11],
   [-60,15],
   [60,-11,-15],
   [-55,2,56,57,58,59,60],
   [-55,26,56,57,58,59,60],
   [-2,-26,-56],
   [-2,-26,-57],
   [-2,-26,-58],
   [-2,-26,-59],
   [-2,-26,-60],
   [-56,4,55,57,58,59,60],
   [-56,24,55,57,58,59,60],
   [-4,-24,-55],
   [-4,-24,-57],
   [-4,-24,-58],
   [-4,-24,-59],
   [-4,-24,-60],
   [-57,6,55,56,58,59,60],
   [-57,22,55,56,58,59,60],
   [-6,-22,-55]]

private def chunk8 : List (List Int) :=
  [[-6,-22,-56],
   [-6,-22,-58],
   [-6,-22,-59],
   [-6,-22,-60],
   [-58,8,55,56,57,59,60],
   [-58,20,55,56,57,59,60],
   [-8,-20,-55],
   [-8,-20,-56],
   [-8,-20,-57],
   [-8,-20,-59],
   [-8,-20,-60],
   [-59,10,55,56,57,58,60],
   [-59,18,55,56,57,58,60],
   [-10,-18,-55],
   [-10,-18,-56],
   [-10,-18,-57],
   [-10,-18,-58],
   [-10,-18,-60],
   [-60,12,55,56,57,58,59],
   [-60,16,55,56,57,58,59],
   [-12,-16,-55],
   [-12,-16,-56],
   [-12,-16,-57],
   [-12,-16,-58]]

private def chunk9 : List (List Int) :=
  [[-12,-16,-59],
   [-61,1],
   [-61,27],
   [61,-1,-27],
   [-62,3],
   [-62,25],
   [62,-3,-25],
   [-63,5],
   [-63,23],
   [63,-5,-23],
   [-64,7],
   [-64,21],
   [64,-7,-21],
   [-65,9],
   [-65,19],
   [65,-9,-19],
   [-66,11],
   [-66,17],
   [66,-11,-17],
   [-67,13],
   [-67,15],
   [67,-13,-15],
   [-61,2,62,63,64,65,66,67],
   [-61,28,62,63,64,65,66,67]]

private def chunk10 : List (List Int) :=
  [[-2,-28,-62],
   [-2,-28,-63],
   [-2,-28,-64],
   [-2,-28,-65],
   [-2,-28,-66],
   [-2,-28,-67],
   [-62,4,61,63,64,65,66,67],
   [-62,26,61,63,64,65,66,67],
   [-4,-26,-61],
   [-4,-26,-63],
   [-4,-26,-64],
   [-4,-26,-65],
   [-4,-26,-66],
   [-4,-26,-67],
   [-63,6,61,62,64,65,66,67],
   [-63,24,61,62,64,65,66,67],
   [-6,-24,-61],
   [-6,-24,-62],
   [-6,-24,-64],
   [-6,-24,-65],
   [-6,-24,-66],
   [-6,-24,-67],
   [-64,8,61,62,63,65,66,67],
   [-64,22,61,62,63,65,66,67]]

private def chunk11 : List (List Int) :=
  [[-8,-22,-61],
   [-8,-22,-62],
   [-8,-22,-63],
   [-8,-22,-65],
   [-8,-22,-66],
   [-8,-22,-67],
   [-65,10,61,62,63,64,66,67],
   [-65,20,61,62,63,64,66,67],
   [-10,-20,-61],
   [-10,-20,-62],
   [-10,-20,-63],
   [-10,-20,-64],
   [-10,-20,-66],
   [-10,-20,-67],
   [-66,12,61,62,63,64,65,67],
   [-66,18,61,62,63,64,65,67],
   [-12,-18,-61],
   [-12,-18,-62],
   [-12,-18,-63],
   [-12,-18,-64],
   [-12,-18,-65],
   [-12,-18,-67],
   [-67,14,61,62,63,64,65,66],
   [-67,16,61,62,63,64,65,66]]

private def chunk12 : List (List Int) :=
  [[-14,-16,-61],
   [-14,-16,-62],
   [-14,-16,-63],
   [-14,-16,-64],
   [-14,-16,-65],
   [-14,-16,-66],
   [-68,1],
   [-68,29],
   [68,-1,-29],
   [-69,3],
   [-69,27],
   [69,-3,-27],
   [-70,5],
   [-70,25],
   [70,-5,-25],
   [-71,7],
   [-71,23],
   [71,-7,-23],
   [-72,9],
   [-72,21],
   [72,-9,-21],
   [-73,11],
   [-73,19],
   [73,-11,-19]]

private def chunk13 : List (List Int) :=
  [[-74,13],
   [-74,17],
   [74,-13,-17],
   [-68,2,69,70,71,72,73,74],
   [-68,30,69,70,71,72,73,74],
   [-2,-30,-69],
   [-2,-30,-70],
   [-2,-30,-71],
   [-2,-30,-72],
   [-2,-30,-73],
   [-2,-30,-74],
   [-69,4,68,70,71,72,73,74],
   [-69,28,68,70,71,72,73,74],
   [-4,-28,-68],
   [-4,-28,-70],
   [-4,-28,-71],
   [-4,-28,-72],
   [-4,-28,-73],
   [-4,-28,-74],
   [-70,6,68,69,71,72,73,74],
   [-70,26,68,69,71,72,73,74],
   [-6,-26,-68],
   [-6,-26,-69],
   [-6,-26,-71]]

private def chunk14 : List (List Int) :=
  [[-6,-26,-72],
   [-6,-26,-73],
   [-6,-26,-74],
   [-71,8,68,69,70,72,73,74],
   [-71,24,68,69,70,72,73,74],
   [-8,-24,-68],
   [-8,-24,-69],
   [-8,-24,-70],
   [-8,-24,-72],
   [-8,-24,-73],
   [-8,-24,-74],
   [-72,10,68,69,70,71,73,74],
   [-72,22,68,69,70,71,73,74],
   [-10,-22,-68],
   [-10,-22,-69],
   [-10,-22,-70],
   [-10,-22,-71],
   [-10,-22,-73],
   [-10,-22,-74],
   [-73,12,68,69,70,71,72,74],
   [-73,20,68,69,70,71,72,74],
   [-12,-20,-68],
   [-12,-20,-69],
   [-12,-20,-70]]

private def chunk15 : List (List Int) :=
  [[-12,-20,-71],
   [-12,-20,-72],
   [-12,-20,-74],
   [-74,14,68,69,70,71,72,73],
   [-74,18,68,69,70,71,72,73],
   [-14,-18,-68],
   [-14,-18,-69],
   [-14,-18,-70],
   [-14,-18,-71],
   [-14,-18,-72],
   [-14,-18,-73],
   [-75,1],
   [-75,31],
   [75,-1,-31],
   [-76,3],
   [-76,29],
   [76,-3,-29],
   [-77,5],
   [-77,27],
   [77,-5,-27],
   [-78,7],
   [-78,25],
   [78,-7,-25],
   [-79,9]]

private def chunk16 : List (List Int) :=
  [[-79,23],
   [79,-9,-23],
   [-80,11],
   [-80,21],
   [80,-11,-21],
   [-81,13],
   [-81,19],
   [81,-13,-19],
   [-75,2,76,77,78,79,80,81],
   [-75,32,76,77,78,79,80,81],
   [-2,-32,-76],
   [-2,-32,-77],
   [-2,-32,-78],
   [-2,-32,-79],
   [-2,-32,-80],
   [-2,-32,-81],
   [-76,4,75,77,78,79,80,81],
   [-76,30,75,77,78,79,80,81],
   [-4,-30,-75],
   [-4,-30,-77],
   [-4,-30,-78],
   [-4,-30,-79],
   [-4,-30,-80],
   [-4,-30,-81]]

private def chunk17 : List (List Int) :=
  [[-77,6,75,76,78,79,80,81],
   [-77,28,75,76,78,79,80,81],
   [-6,-28,-75],
   [-6,-28,-76],
   [-6,-28,-78],
   [-6,-28,-79],
   [-6,-28,-80],
   [-6,-28,-81],
   [-78,8,75,76,77,79,80,81],
   [-78,26,75,76,77,79,80,81],
   [-8,-26,-75],
   [-8,-26,-76],
   [-8,-26,-77],
   [-8,-26,-79],
   [-8,-26,-80],
   [-8,-26,-81],
   [-79,10,75,76,77,78,80,81],
   [-79,24,75,76,77,78,80,81],
   [-10,-24,-75],
   [-10,-24,-76],
   [-10,-24,-77],
   [-10,-24,-78],
   [-10,-24,-80],
   [-10,-24,-81]]

private def chunk18 : List (List Int) :=
  [[-80,12,75,76,77,78,79,81],
   [-80,22,75,76,77,78,79,81],
   [-12,-22,-75],
   [-12,-22,-76],
   [-12,-22,-77],
   [-12,-22,-78],
   [-12,-22,-79],
   [-12,-22,-81],
   [-81,14,75,76,77,78,79,80],
   [-81,20,75,76,77,78,79,80],
   [-14,-20,-75],
   [-14,-20,-76],
   [-14,-20,-77],
   [-14,-20,-78],
   [-14,-20,-79],
   [-14,-20,-80],
   [-82,3],
   [-82,31],
   [82,-3,-31],
   [-83,5],
   [-83,29],
   [83,-5,-29],
   [-84,7],
   [-84,27]]

private def chunk19 : List (List Int) :=
  [[84,-7,-27],
   [-85,9],
   [-85,25],
   [85,-9,-25],
   [-86,11],
   [-86,23],
   [86,-11,-23],
   [-87,13],
   [-87,21],
   [87,-13,-21],
   [-82,4,83,84,85,86,87],
   [-82,32,83,84,85,86,87],
   [-4,-32,-83],
   [-4,-32,-84],
   [-4,-32,-85],
   [-4,-32,-86],
   [-4,-32,-87],
   [-83,6,82,84,85,86,87],
   [-83,30,82,84,85,86,87],
   [-6,-30,-82],
   [-6,-30,-84],
   [-6,-30,-85],
   [-6,-30,-86],
   [-6,-30,-87]]

private def chunk20 : List (List Int) :=
  [[-84,8,82,83,85,86,87],
   [-84,28,82,83,85,86,87],
   [-8,-28,-82],
   [-8,-28,-83],
   [-8,-28,-85],
   [-8,-28,-86],
   [-8,-28,-87],
   [-85,10,82,83,84,86,87],
   [-85,26,82,83,84,86,87],
   [-10,-26,-82],
   [-10,-26,-83],
   [-10,-26,-84],
   [-10,-26,-86],
   [-10,-26,-87],
   [-86,12,82,83,84,85,87],
   [-86,24,82,83,84,85,87],
   [-12,-24,-82],
   [-12,-24,-83],
   [-12,-24,-84],
   [-12,-24,-85],
   [-12,-24,-87],
   [-87,14,82,83,84,85,86],
   [-87,22,82,83,84,85,86],
   [-14,-22,-82]]

private def chunk21 : List (List Int) :=
  [[-14,-22,-83],
   [-14,-22,-84],
   [-14,-22,-85],
   [-14,-22,-86],
   [-88,5],
   [-88,31],
   [88,-5,-31],
   [-89,7],
   [-89,29],
   [89,-7,-29],
   [-90,9],
   [-90,27],
   [90,-9,-27],
   [-91,11],
   [-91,25],
   [91,-11,-25],
   [-92,13],
   [-92,23],
   [92,-13,-23],
   [-88,6,89,90,91,92],
   [-88,32,89,90,91,92],
   [-6,-32,-89],
   [-6,-32,-90],
   [-6,-32,-91]]

private def chunk22 : List (List Int) :=
  [[-6,-32,-92],
   [-89,8,88,90,91,92],
   [-89,30,88,90,91,92],
   [-8,-30,-88],
   [-8,-30,-90],
   [-8,-30,-91],
   [-8,-30,-92],
   [-90,10,88,89,91,92],
   [-90,28,88,89,91,92],
   [-10,-28,-88],
   [-10,-28,-89],
   [-10,-28,-91],
   [-10,-28,-92],
   [-91,12,88,89,90,92],
   [-91,26,88,89,90,92],
   [-12,-26,-88],
   [-12,-26,-89],
   [-12,-26,-90],
   [-12,-26,-92],
   [-92,14,88,89,90,91],
   [-92,24,88,89,90,91],
   [-14,-24,-88],
   [-14,-24,-89],
   [-14,-24,-90]]

private def chunk23 : List (List Int) :=
  [[-14,-24,-91],
   [-93,7],
   [-93,31],
   [93,-7,-31],
   [-94,9],
   [-94,29],
   [94,-9,-29],
   [-95,11],
   [-95,27],
   [95,-11,-27],
   [-96,13],
   [-96,25],
   [96,-13,-25],
   [-93,8,94,95,96],
   [-93,32,94,95,96],
   [-8,-32,-94],
   [-8,-32,-95],
   [-8,-32,-96],
   [-94,10,93,95,96],
   [-94,30,93,95,96],
   [-10,-30,-93],
   [-10,-30,-95],
   [-10,-30,-96],
   [-95,12,93,94,96]]

private def chunk24 : List (List Int) :=
  [[-95,28,93,94,96],
   [-12,-28,-93],
   [-12,-28,-94],
   [-12,-28,-96],
   [-96,14,93,94,95],
   [-96,26,93,94,95],
   [-14,-26,-93],
   [-14,-26,-94],
   [-14,-26,-95],
   [-97,9],
   [-97,31],
   [97,-9,-31],
   [-98,11],
   [-98,29],
   [98,-11,-29],
   [-99,13],
   [-99,27],
   [99,-13,-27],
   [-97,10,98,99],
   [-97,32,98,99],
   [-10,-32,-98],
   [-10,-32,-99],
   [-98,12,97,99],
   [-98,30,97,99]]

private def chunk25 : List (List Int) :=
  [[-12,-30,-97],
   [-12,-30,-99],
   [-99,14,97,98],
   [-99,28,97,98],
   [-14,-28,-97],
   [-14,-28,-98],
   [-100,11],
   [-100,31],
   [100,-11,-31],
   [-101,13],
   [-101,29],
   [101,-13,-29],
   [-100,12,101],
   [-100,32,101],
   [-12,-32,-101],
   [-101,14,100],
   [-101,30,100],
   [-14,-30,-100],
   [-102,13],
   [-102,31],
   [102,-13,-31],
   [-102,14],
   [-102,32]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-2] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,3] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-4] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,5] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-6] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-5,6] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,7] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-8] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,9] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-10] := hm 1 9 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,11] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-12] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-14] := hm 1 15 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,34,35,36,37,38,39] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-15] := hm 1 20 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,17] := hm 2 0 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-17] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,3] := hm 2 2 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3,-15] := hm 2 4 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,18,42] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-42] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,4,41] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-41] := hm 2 10 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,19] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-19] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3,-17] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,5] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-5,-15] := hm 2 19 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-44] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-45] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,4,43,45] := hm 3 0 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,6,43,44] := hm 3 4 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-43] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-44] := hm 3 7 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,21] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-21] := hm 3 10 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,19] := hm 3 12 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,17] := hm 3 15 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-7,-15] := hm 3 19 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-47] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-48] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-49] := hm 4 0 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,8,46,47,48] := hm 4 11 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-46] := hm 4 13 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-47] := hm 4 14 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-48] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,23] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-23] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,3] := hm 4 19 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,19] := hm 4 23 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,17] := hm 5 2 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-9,-15] := hm 5 6 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-51] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-52] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 5 12 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,10,50,51,52,53] := hm 6 7 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-50] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-51] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-52] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-53] := hm 6 12 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-25] := hm 6 15 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,19] := hm 6 23 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-11,-15] := hm 7 6 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-56] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-57] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 7 13 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-55] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-56] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-57] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-58] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-59] := hm 9 0 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-27] := hm 9 3 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-3,-25] := hm 9 6 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-5,-23] := hm 9 9 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-7,-21] := hm 9 12 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-11,-17] := hm 9 18 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-13,-15] := hm 9 21 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-62] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-63] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-64] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 10 5 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-67] := hm 10 13 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-67] := hm 10 21 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-67] := hm 11 5 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-67] := hm 11 13 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-67] := hm 11 21 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-61] := hm 12 0 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-62] := hm 12 1 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-63] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-64] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-65] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-66] := hm 12 5 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,29] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-1,-29] := hm 12 8 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,27] := hm 12 10 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,19] := hm 12 22 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-13,-17] := hm 13 2 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,30,69,70,71,72,73,74] := hm 13 4 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-70] := hm 13 6 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-71] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 13 8 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-73] := hm 13 9 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 13 10 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,6,68,69,71,72,73,74] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,26,68,69,71,72,73,74] := hm 13 20 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,69,70,72,73,74] := hm 14 3 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,24,68,69,70,72,73,74] := hm 14 4 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,10,68,69,70,71,73,74] := hm 14 11 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,22,68,69,70,71,73,74] := hm 14 12 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,12,68,69,70,71,72,74] := hm 14 19 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,20,68,69,70,71,72,74] := hm 14 20 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,18,68,69,70,71,72,73] := hm 15 4 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-68] := hm 15 5 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-70] := hm 15 7 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-71] := hm 15 8 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-72] := hm 15 9 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-73] := hm 15 10 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-1,-31] := hm 15 13 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-3,-29] := hm 15 16 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,27] := hm 15 18 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-7,-25] := hm 15 22 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-9,-23] := hm 16 1 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-11,-21] := hm 16 4 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-13,-19] := hm 16 7 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-76] := hm 16 10 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-78] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-79] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 16 15 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-75] := hm 16 18 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-75] := hm 17 10 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-75] := hm 17 18 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-75] := hm 18 2 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-3,-31] := hm 18 18 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,29] := hm 18 20 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,27] := hm 18 23 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-13,-21] := hm 19 9 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,4,83,84,85,86,87] := hm 19 10 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-83] := hm 19 12 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-85] := hm 19 14 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-86] := hm 19 15 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-87] := hm 19 16 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,6,82,84,85,86,87] := hm 19 17 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,30,82,84,85,86,87] := hm 19 18 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,10,82,83,84,86,87] := hm 20 7 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,26,82,83,84,86,87] := hm 20 8 _ rfl

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,12,82,83,84,85,87] := hm 20 14 _ rfl

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,24,82,83,84,85,87] := hm 20 15 _ rfl

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,22,82,83,84,85,86] := hm 20 22 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-82] := hm 20 23 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-83] := hm 21 0 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-85] := hm 21 2 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-86] := hm 21 3 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-5,-31] := hm 21 6 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,29] := hm 21 8 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,27] := hm 21 11 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,25] := hm 21 14 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,23] := hm 21 17 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-13,-23] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,89,90,91,92] := hm 21 19 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-89] := hm 21 21 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-91] := hm 21 23 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-92] := hm 22 0 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,8,88,90,91,92] := hm 22 1 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,30,88,90,91,92] := hm 22 2 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,12,88,89,90,92] := hm 22 13 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,26,88,89,90,92] := hm 22 14 _ rfl

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,24,88,89,90,91] := hm 22 20 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-88] := hm 22 21 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-89] := hm 22 22 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-91] := hm 23 0 _ rfl

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-7,-31] := hm 23 3 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,29] := hm 23 5 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,27] := hm 23 8 _ rfl

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,25] := hm 23 11 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-13,-25] := hm 23 12 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,94,95,96] := hm 23 13 _ rfl

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-94] := hm 23 15 _ rfl

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-96] := hm 23 17 _ rfl

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,10,93,95,96] := hm 23 18 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,30,93,95,96] := hm 23 19 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,26,93,94,95] := hm 24 5 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-93] := hm 24 6 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-94] := hm 24 7 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,9] := hm 24 9 _ rfl

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-9,-31] := hm 24 11 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,29] := hm 24 13 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-11,-29] := hm 24 14 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,27] := hm 24 16 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,10,98,99] := hm 24 18 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-98] := hm 24 20 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,12,97,99] := hm 24 22 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,30,97,99] := hm 24 23 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-11,-31] := hm 25 8 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,29] := hm 25 10 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-13,-29] := hm 25 11 _ rfl

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,12,101] := hm 25 12 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-101] := hm 25 14 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-100] := hm 25 17 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-13,-31] := hm 25 20 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h10 hm _s0 v0

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h18 hm _s0 v0

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h22 hm v0 _s0

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h40 hm v0 _s0

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,35,36,37,38] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 32 := fun arg => h628 hm arg
  have _s1 : ¬p 38 := fun arg => h629 hm arg
  exact h42 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h626 hm arg)
  exact h45 hm v0 _s0 _s1

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  exact h50 hm v0 _s0 v1

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h626 hm arg)
  exact h53 hm v0 v1 _s0

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h56 hm _s0 v0 v1

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-41] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h59 hm v0 _s0 v1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  exact h62 hm v0 _s0 v1

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h626 hm arg)
  exact h68 hm v0 v1 _s0

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h71 hm _s0 v0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h72 hm _s0 v0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-43] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h626 hm arg)
  exact h92 hm v0 v1 _s0

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h97 hm _s0 v0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-46] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-47] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-48] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h626 hm arg)
  exact h127 hm v0 v1 _s0

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-50] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-51] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-52] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-53] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h626 hm arg)
  exact h175 hm v0 v1 _s0

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-55] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h213 hm v0 _s0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-56] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h214 hm v0 _s0 v1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-57] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h215 hm v0 _s0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-58] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-59] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h625 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h626 hm arg)
  exact h238 hm v0 _s0 _s1

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 66 := Classical.byContradiction (fun arg => h673 hm arg)
  exact h246 hm _s0 v0 _s1

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h673 hm arg)
  exact h254 hm v0 v1 _s0

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h673 hm arg)
  exact h262 hm v0 v1 _s0

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h673 hm arg)
  exact h270 hm v0 v1 _s0

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h673 hm arg)
  exact h278 hm v0 v1 _s0

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h673 hm arg)
  exact h286 hm v0 v1 _s0

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h289 hm _s0 _s1 v0

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 60 := fun arg => h685 hm arg
  exact h672 hm _s0 v0

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h290 hm _s0 _s1 v0

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h291 hm _s0 _s1 v0

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h292 hm _s0 _s1 v0

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h293 hm _s0 _s1 v0

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h294 hm _s0 _s1 v0

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  exact h297 hm v0 _s0 v1

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h686 hm arg
  exact h299 hm v0 _s0

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-17] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h625 hm arg)
  exact h315 hm v0 _s0 v1

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,30,70,71,72,73,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h317 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h319 hm _s0 v0 v1

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h320 hm _s0 v0 v1

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h321 hm _s0 v0 v1

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h322 hm _s0 v0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h323 hm _s0 v0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,6,68,71,72,73,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h332 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,26,68,71,72,73,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h333 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,70,72,73,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h340 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,24,68,70,72,73,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h341 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,10,68,70,71,73,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h348 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,22,68,70,71,73,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h349 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,12,68,70,71,72,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h356 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,20,68,70,71,72,74] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h357 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,18,68,70,71,72,73] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 68 := fun arg => h693 hm arg
  exact h365 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-68] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h366 hm _s0 v0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-70] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h368 hm _s0 v0 v1

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-71] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h369 hm _s0 v0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-72] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h370 hm _s0 v0 v1

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-73] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h371 hm _s0 v0 v1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h624 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h627 hm arg)
  exact h374 hm v0 _s0 _s1

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h686 hm arg
  exact h379 hm v0 _s0

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-19] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h625 hm arg)
  exact h392 hm v0 _s0 v1

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h395 hm _s0 _s1 v0

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h397 hm _s0 _s1 v0

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h398 hm _s0 _s1 v0

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h399 hm _s0 _s1 v0

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h400 hm _s0 _s1 v0

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 80 := fun arg => h722 hm arg
  exact h717 hm _s0 v0

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h723 hm arg
  exact h12 hm v0 _s0

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h723 hm arg
  exact h61 hm v0 _s0

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h723 hm arg
  exact h85 hm v0 _s0

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h723 hm arg
  exact h120 hm v0 _s0

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h723 hm arg
  exact h168 hm v0 _s0

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h723 hm arg
  exact h311 hm v0 _s0

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h715 hm arg)
  exact h403 hm v0 v1 _s0

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h715 hm arg)
  exact h419 hm v0 v1 _s0

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h715 hm arg)
  exact h427 hm v0 v1 _s0

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h715 hm arg)
  exact h435 hm v0 v1 _s0

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-3] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h627 hm arg)
  exact h451 hm v0 v1 _s0

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h686 hm arg
  exact h456 hm v0 _s0

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-21] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h625 hm arg)
  exact h466 hm v0 _s0 v1

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,4,83,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h735 hm arg
  exact h467 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-83] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h469 hm v0 _s0 v1

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-85] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h471 hm v0 _s0 v1

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-86] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h472 hm v0 _s0 v1

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-87] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h473 hm v0 _s0 v1

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,6,82,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h735 hm arg
  exact h474 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,30,82,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h735 hm arg
  exact h475 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,10,82,83,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h735 hm arg
  exact h488 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,26,82,83,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h735 hm arg
  exact h489 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,12,82,83,85,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h735 hm arg
  exact h495 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,24,82,83,85,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h735 hm arg
  exact h496 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,22,82,83,85,86] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h735 hm arg
  exact h503 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-82] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h504 hm _s0 v0 v1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-83] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h505 hm _s0 v0 v1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-85] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h507 hm _s0 v0 v1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-86] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h508 hm _s0 v0 v1

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-5] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h627 hm arg)
  exact h511 hm v0 v1 _s0

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h686 hm arg
  exact h516 hm v0 _s0

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-23] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h625 hm arg)
  exact h523 hm v0 _s0 v1

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,89,91,92] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 89 := fun arg => h754 hm arg
  exact h524 hm v0 v1 v2 _s0 v3 v4

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-89] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h526 hm v0 _s0 v1

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-91] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h528 hm v0 _s0 v1

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-92] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h529 hm v0 _s0 v1

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,8,88,91,92] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 89 := fun arg => h754 hm arg
  exact h530 hm v0 v1 v2 _s0 v3 v4

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,30,88,91,92] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 89 := fun arg => h754 hm arg
  exact h531 hm v0 v1 v2 _s0 v3 v4

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,12,88,89,92] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 89 := fun arg => h754 hm arg
  exact h542 hm v0 v1 v2 v3 _s0 v4

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,26,88,89,92] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 89 := fun arg => h754 hm arg
  exact h543 hm v0 v1 v2 v3 _s0 v4

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,24,88,89,91] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 89 := fun arg => h754 hm arg
  exact h549 hm v0 v1 v2 v3 _s0 v4

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-88] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h550 hm _s0 v0 v1

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-89] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h551 hm _s0 v0 v1

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-91] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h553 hm _s0 v0 v1

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-7] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h627 hm arg)
  exact h556 hm v0 v1 _s0

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h686 hm arg
  exact h561 hm v0 _s0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-25] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h625 hm arg)
  exact h565 hm v0 _s0 v1

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,94,96] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 94 := fun arg => h769 hm arg
  exact h566 hm v0 v1 v2 _s0 v3

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-94] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h568 hm v0 _s0 v1

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-96] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h570 hm v0 _s0 v1

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,10,93,96] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 94 := fun arg => h769 hm arg
  exact h571 hm v0 v1 v2 _s0 v3

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,30,93,96] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 94 := fun arg => h769 hm arg
  exact h572 hm v0 v1 v2 _s0 v3

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,26,93,94] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 94 := fun arg => h769 hm arg
  exact h582 hm v0 v1 v2 v3 _s0

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-93] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h583 hm _s0 v0 v1

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-94] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h584 hm _s0 v0 v1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-9] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h627 hm arg)
  exact h588 hm v0 v1 _s0

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h686 hm arg
  exact h593 hm v0 _s0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,10,98] := by
  intro v0 v1 v2
  have _s0 : ¬p 98 := fun arg => h780 hm arg
  exact h595 hm v0 v1 v2 _s0

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-98] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h597 hm v0 _s0 v1

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,12,97] := by
  intro v0 v1 v2
  have _s0 : ¬p 98 := fun arg => h780 hm arg
  exact h599 hm v0 v1 v2 _s0

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,30,97] := by
  intro v0 v1 v2
  have _s0 : ¬p 98 := fun arg => h780 hm arg
  exact h600 hm v0 v1 v2 _s0

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-11] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h627 hm arg)
  exact h609 hm v0 v1 _s0

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-29] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h625 hm arg)
  exact h612 hm v0 _s0 v1

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-101] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h615 hm v0 _s0 v1

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-100] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h618 hm _s0 v0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h625 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h627 hm arg)
  exact h621 hm v0 _s0 _s1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,-101] := by
  intro v0 v1
  have _s0 : ¬p 75 := fun arg => h718 hm arg
  have _s1 : ¬p 78 := fun arg => h720 hm arg
  have _s2 : ¬p 51 := fun arg => h727 hm arg
  have _s3 : p 28 := Classical.byContradiction (fun arg => h611 hm v1 arg)
  have _s4 : ¬p 2 := fun arg => h377 hm _s0 arg _s3
  have _s5 : ¬p 41 := fun arg => h51 hm arg _s4
  have _s6 : p 67 := Classical.byContradiction (fun arg => h692 hm arg _s3)
  have _s7 : ¬p 17 := fun arg => h710 hm arg _s6
  have _s8 : ¬p 40 := fun arg => h55 hm arg _s7 _s5
  have _s9 : ¬p 16 := fun arg => h632 hm _s8 arg
  have _s10 : ¬p 52 := fun arg => h123 hm arg _s9
  have _s11 : ¬p 50 := fun arg => h116 hm arg _s4
  have _s12 : ¬p 11 := fun arg => h787 hm arg v1
  have _s13 : ¬p 9 := fun arg => h782 hm arg v0
  have _s14 : p 96 := Classical.byContradiction (fun arg => h783 hm v0 _s12 arg)
  have _s15 : p 8 := Classical.byContradiction (fun arg => h586 hm _s14 arg)
  have _s16 : p 53 := Classical.byContradiction (fun arg => h651 hm arg _s15)
  have _s17 : ¬p 22 := fun arg => h386 hm _s1 _s15 arg
  have _s18 : p 49 := Classical.byContradiction (fun arg => h152 hm _s16 _s13 arg _s11 _s2 _s10)
  exact h114 hm _s18 _s17

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,44] := by
  intro v0 v1
  have _s0 : ¬p 42 := fun arg => h725 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h27 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h28 hm v0 arg
  have _s3 : p 44 := Classical.byContradiction (fun arg => h637 hm arg _s1)
  exact h77 hm _s3 _s2 _s0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,98] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s1 : ¬p 9 := fun arg => h34 hm v0 arg
  have _s2 : p 96 := Classical.byContradiction (fun arg => h779 hm arg _s0)
  exact h781 hm _s2 _s1 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 75 := fun arg => h718 hm arg
  have _s1 : ¬p 63 := fun arg => h689 hm arg
  have _s2 : ¬p 46 := fun arg => h726 hm arg
  have _s3 : p 28 := Classical.byContradiction (fun arg => h611 hm v0 arg)
  have _s4 : p 67 := Classical.byContradiction (fun arg => h692 hm arg _s3)
  have _s5 : ¬p 2 := fun arg => h377 hm _s0 arg _s3
  have _s6 : ¬p 17 := fun arg => h710 hm arg _s4
  have _s7 : ¬p 33 := fun arg => h24 hm arg _s5
  have _s8 : ¬p 41 := fun arg => h51 hm arg _s5
  have _s9 : ¬p 43 := fun arg => h63 hm arg _s5
  have _s10 : ¬p 40 := fun arg => h55 hm arg _s6 _s8
  have _s11 : ¬p 16 := fun arg => h632 hm _s10 arg
  have _s12 : ¬p 47 := fun arg => h88 hm arg _s11
  have _s13 : ¬p 97 := fun arg => h790 hm arg v0
  have _s14 : ¬p 10 := fun arg => h591 hm _s13 arg _s3
  have _s15 : ¬p 37 := fun arg => h36 hm arg _s14
  have _s16 : ¬p 34 := fun arg => h791 hm arg _s9
  have _s17 : ¬p 36 := fun arg => h792 hm arg _s13
  have _s18 : p 35 := Classical.byContradiction (fun arg => h630 hm _s7 _s16 arg _s17 _s15)
  have _s19 : p 6 := Classical.byContradiction (fun arg => h30 hm _s18 arg)
  have _s20 : ¬p 7 := fun arg => h31 hm _s18 arg
  have _s21 : p 48 := Classical.byContradiction (fun arg => h643 hm arg _s19)
  have _s22 : ¬p 20 := fun arg => h229 hm _s1 _s19 arg
  have _s23 : p 45 := Classical.byContradiction (fun arg => h108 hm _s21 _s20 arg _s2 _s12)
  exact h82 hm _s23 _s22

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 100 := fun arg => h793 hm arg
  exact h786 hm _s0 v0

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h794 hm arg
  exact h17 hm v0 _s0

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h794 hm arg
  exact h296 hm v0 _s0

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h794 hm arg
  exact h453 hm v0 _s0

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h794 hm arg
  exact h513 hm v0 _s0

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h794 hm arg
  exact h558 hm v0 _s0

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h794 hm arg
  exact h590 hm v0 _s0

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 97 := fun arg => h800 hm arg
  exact h792 hm v0 _s0

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 77 := fun arg => h719 hm arg
  have _s1 : ¬p 93 := fun arg => h799 hm arg
  have _s2 : p 6 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s3 : ¬p 7 := fun arg => h31 hm v0 arg
  have _s4 : ¬p 24 := fun arg => h383 hm _s0 _s2 arg
  have _s5 : p 92 := Classical.byContradiction (fun arg => h768 hm arg _s2)
  have _s6 : ¬p 95 := fun arg => h564 hm arg _s4
  exact h771 hm _s5 _s3 _s1 _s6

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,38] := by
  intro v0 v1
  have _s0 : ¬p 42 := fun arg => h725 hm arg
  have _s1 : ¬p 36 := fun arg => h801 hm arg
  have _s2 : ¬p 35 := fun arg => h802 hm arg
  have _s3 : p 33 := Classical.byContradiction (fun arg => h630 hm arg v0 _s2 _s1 v1)
  have _s4 : p 2 := Classical.byContradiction (fun arg => h24 hm _s3 arg)
  have _s5 : ¬p 3 := fun arg => h25 hm _s3 arg
  have _s6 : p 41 := Classical.byContradiction (fun arg => h633 hm arg _s4)
  have _s7 : p 40 := Classical.byContradiction (fun arg => h57 hm _s6 _s5 arg)
  have _s8 : p 16 := Classical.byContradiction (fun arg => h49 hm _s7 arg)
  have _s9 : p 43 := Classical.byContradiction (fun arg => h65 hm arg _s4 _s8)
  have _s10 : p 44 := Classical.byContradiction (fun arg => h73 hm _s9 _s5 _s0 arg)
  have _s11 : ¬p 5 := fun arg => h641 hm arg _s9
  have _s12 : p 4 := Classical.byContradiction (fun arg => h66 hm _s10 arg)
  exact h29 hm v0 _s12 _s11

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 62 := fun arg => h688 hm arg
  have _s1 : ¬p 61 := fun arg => h687 hm arg
  have _s2 : ¬p 88 := fun arg => h798 hm arg
  have _s3 : p 4 := Classical.byContradiction (fun arg => h27 hm v0 arg)
  have _s4 : ¬p 5 := fun arg => h28 hm v0 arg
  have _s5 : p 43 := Classical.byContradiction (fun arg => h791 hm v0 arg)
  have _s6 : ¬p 22 := fun arg => h226 hm _s0 _s3 arg
  have _s7 : p 87 := Classical.byContradiction (fun arg => h753 hm arg _s3)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h63 hm _s5 arg)
  have _s9 : ¬p 91 := fun arg => h522 hm arg _s6
  have _s10 : ¬p 24 := fun arg => h223 hm _s1 _s8 arg
  have _s11 : p 90 := Classical.byContradiction (fun arg => h756 hm _s7 _s4 _s2 arg _s9)
  exact h519 hm _s11 _s10

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h804 hm arg
  exact h803 hm _s0 v0

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h805 hm arg)
  exact h36 hm _s0 v0

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h805 hm arg)
  exact h37 hm _s0 v0

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h661 hm v0 _s0

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h806 hm arg)
  have _s1 : ¬p 65 := fun arg => h691 hm arg
  exact h235 hm _s1 _s0 v0

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h806 hm arg)
  have _s1 : ¬p 79 := fun arg => h721 hm arg
  exact h389 hm _s1 _s0 v0

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h785 hm v0 _s0

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 99 := Classical.byContradiction (fun arg => h811 hm arg)
  have _s1 : ¬p 11 := fun arg => h807 hm arg
  have _s2 : ¬p 100 := fun arg => h793 hm arg
  exact h613 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h812 hm)

theorem decoded : (numeric data).relabel (decode 6 8) = specification 6 8 [] := by rfl

theorem covered : (specification 6 8 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 8) unsat

#print axioms covered

end Green28R06.Pair06x08

